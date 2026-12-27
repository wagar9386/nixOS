{ ... }:

{
  virtualisation.oci-containers.containers.minecraft = {
    image = "docker.io/itzg/minecraft-server:java21";
    ports = [ "25565:25565" ];
    volumes = [ "/var/lib/minecraft:/data" ];
    environment = {
      EULA = "TRUE";
      TYPE = "MODRINTH";
      MODRINTH_MODPACK = "better-adventures-plus-plus";
      MODRINTH_VERSION = "1.3.0";
      VERSION = "1.21.11";
      MEMORY = "6G";
    };
  };

  systemd.tmpfiles.rules = [ "d /var/lib/minecraft 0755 1000 1000 -" ];

  networking.firewall.allowedTCPPorts = [ 25565 ];
}
