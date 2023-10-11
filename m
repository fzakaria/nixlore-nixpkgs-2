From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] 23.11 release notes: order new modules section alphabetically
Date: Wed, 11 Oct 2023 15:46:32 +0000
Message-ID: <260467.patch.e622d1b7be4d@nixpkgs.nixlore.dev>
In-Reply-To: <260467@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467/commits/e622d1b7be4df6a548d8385ec211fbbf766789b6
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   | 96 +++++++++----------
 1 file changed, 48 insertions(+), 48 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 5e5c75e49625..8eac0ebd87ec 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -31,16 +31,16 @@
 
 ## New Services {#sec-release-23.11-new-services}
 
-[services.mchprs](#opt-services.mchprs.enable)
-: [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone.
+<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-[services.acme-dns](#opt-services.acme-dns.enable)
-: [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely.
+[hardware.infiniband.enable](#opt-hardware.infiniband.enable)
+: `hardware/infiniband.nix` adds infiniband subnet manager support using an [opensm](https://github.com/linux-rdma/opensm) systemd-template service, instantiated on card guids. The module also adds kernel modules and cli tooling to help administrators debug and measure performance.
 
-[services.frp](#opt-services.frp.enable)
-: [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the Internet.
+[networking.jool.enable](#opt-networking.jool.enable)
+: [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and SIIT implementation, providing translation between IPv4 and IPv6.
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+[programs.ns-usbloader](#opt-programs.ns-usbloader.enable)
+: [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew.
 
 [programs.river](#opt-programs.river.enable)
 : [river](https://github.com/riverwm/river), a dynamic tiling wayland compositor.
@@ -48,71 +48,71 @@
 [programs.wayfire](#opt-programs.wayfire.enable)
 : [wayfire](https://wayfire.org), A modular and extensible wayland compositor.
 
-[services.hddfancontrol](#opt-services.hddfancontrol.enable)
-: [hddfancontrol](https://github.com/desbma/hddfancontrol), a service to regulate fan speeds based on hard drive temperature.
+[services.acme-dns](#opt-services.acme-dns.enable)
+: [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely.
 
-[services.gotosocial](#opt-services.gotosocial.enable)
-: [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang.
+[services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable)
+: [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system.
+
+[services.audiobookshelf](#opt-services.audiobookshelf.enable)
+: [audiobookshelf](https://github.com/advplyr/audiobookshelf/), a self-hosted audiobook and podcast server.
 
 [services.castopod](#opt-services.castopod.enable)
 : [Castopod](https://castopod.org/), an open-source hosting platform made for podcasters who want to engage and interact with their audience.
 
-[services.typesense](#opt-services.typesense.enable)
-: [Typesense](https://github.com/typesense/typesense), a fast, typo-tolerant search engine for building delightful search experiences.
-
-[programs.ns-usbloader](#opt-programs.ns-usbloader.enable)
-: [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew.
-
-[services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable)
-: [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system.
-
-[services.prometheus.exporters.mysqld](#opt-services.prometheus.exporters.mysqld.enable)
-: [Prometheus MySQL exporter](https://github.com/prometheus/mysqld_exporter), a MySQL server exporter for Prometheus.
+[services.ebusd](#opt-services.ebusd.enable)
+: [ebusd](https://ebusd.eu), a daemon for handling communication with eBUS devices connected to a 2-wire bus system (“energy bus” used by numerous heating systems).
 
-[services.sitespeed-io](#opt-services.sitespeed-io.enable)
-: [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites.
+[services.eris-server](#opt-services.eris-server.enable)
+: [eris-server](https://codeberg.org/eris/eris-go). [ERIS](https://eris.codeberg.page/) is an encoding for immutable storage and this server provides block exchange as well as content decoding over HTTP and through a FUSE file-system.
 
-[services.stalwart-mail](#opt-services.stalwart-mail.enable)
-: [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP, JMAP).
+[services.frp](#opt-services.frp.enable)
+: [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the Internet.
 
-[networking.jool.enable](#opt-networking.jool.enable)
-: [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and SIIT implementation, providing translation between IPv4 and IPv6.
+[services.gotosocial](#opt-services.gotosocial.enable)
+: [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang.
 
 [services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable)
 : [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway.
 
-[services.pgbouncer](#opt-services.pgbouncer.enable)
-: [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler.
+[services.hddfancontrol](#opt-services.hddfancontrol.enable)
+: [hddfancontrol](https://github.com/desbma/hddfancontrol), a service to regulate fan speeds based on hard drive temperature.
 
-[services.trust-dns](#opt-services.trust-dns.enable)
-: [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up.
+[services.honk](#opt-services.honk.enable)
+: [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
 
-[services.ebusd](#opt-services.ebusd.enable)
-: [ebusd](https://ebusd.eu), a daemon for handling communication with eBUS devices connected to a 2-wire bus system (“energy bus” used by numerous heating systems).
+[services.mchprs](#opt-services.mchprs.enable)
+: [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone.
 
-[systemd.sysupdate](opt-systemd.sysupdate)
-: [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html), atomically updates the host OS, container images, portable service images or other sources.
+[services.netclient](#opt-services.netclient.enable)
+: [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client.
 
-[services.eris-server](#opt-services.eris-server.enable)
-: [eris-server](https://codeberg.org/eris/eris-go). [ERIS](https://eris.codeberg.page/) is an encoding for immutable storage and this server provides block exchange as well as content decoding over HTTP and through a FUSE file-system.
+[services.nncp](#opt-services.nncp.caller.enable)
+: [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings).
 
-[hardware.infiniband.enable](#opt-hardware.infiniband.enable)
-: `hardware/infiniband.nix` adds infiniband subnet manager support using an [opensm](https://github.com/linux-rdma/opensm) systemd-template service, instantiated on card guids. The module also adds kernel modules and cli tooling to help administrators debug and measure performance.
+[services.pgbouncer](#opt-services.pgbouncer.enable)
+: [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler.
 
-[services.honk](#opt-services.honk.enable)
-: [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
+[services.prometheus.exporters.mysqld](#opt-services.prometheus.exporters.mysqld.enable)
+: [Prometheus MySQL exporter](https://github.com/prometheus/mysqld_exporter), a MySQL server exporter for Prometheus.
 
-[services.nncp](#opt-services.nncp.caller.enable)
-: [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings).
+[services.sitespeed-io](#opt-services.sitespeed-io.enable)
+: [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites.
 
-[services.audiobookshelf](#opt-services.audiobookshelf.enable)
-: [audiobookshelf](https://github.com/advplyr/audiobookshelf/), a self-hosted audiobook and podcast server.
+[services.stalwart-mail](#opt-services.stalwart-mail.enable)
+: [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP, JMAP).
+
+[services.trust-dns](#opt-services.trust-dns.enable)
+: [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up.
+
+[services.typesense](#opt-services.typesense.enable)
+: [Typesense](https://github.com/typesense/typesense), a fast, typo-tolerant search engine for building delightful search experiences.
 
 [services.zitadel](#opt-services.zitadel.enable)
 : [ZITADEL](https://zitadel.com), a turnkey identity and access management platform.
 
-[services.netclient](#opt-services.netclient.enable)
-: [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client.
+[systemd.sysupdate](opt-systemd.sysupdate)
+: [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html), atomically updates the host OS, container images, portable service images or other sources.
 
 <!-- Find their modules and add them to the previous list -->
 miscellaneous
