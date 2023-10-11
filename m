From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] 23.11 release notes: change new services list to a listing of 'definitions'
Date: Wed, 11 Oct 2023 15:46:30 +0000
Message-ID: <260467.patch.1f6dd753fac2@nixpkgs.nixlore.dev>
In-Reply-To: <260467@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467/commits/1f6dd753fac23c3effe6c79e4bd0827b3f78c5ee
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   | 84 ++++++++++++-------
 1 file changed, 55 insertions(+), 29 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index f2c9ee41c230..aa9d5511b151 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -31,70 +31,96 @@
 
 ## New Services {#sec-release-23.11-new-services}
 
-- [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone. Available as [services.mchprs](#opt-services.mchprs.enable).
+[services.mchprs](#opt-services.mchprs.enable)
+: [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone.
 
-- [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely. Available as [services.acme-dns](#opt-services.acme-dns.enable).
+[services.acme-dns](#opt-services.acme-dns.enable)
+: [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely.
 
-- [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the Internet. Available as [services.frp](#opt-services.frp.enable).
+[services.frp](#opt-services.frp.enable)
+: [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the Internet.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- [river](https://github.com/riverwm/river), A dynamic tiling wayland compositor. Available as [programs.river](#opt-programs.river.enable).
+[programs.river](#opt-programs.river.enable)
+: [river](https://github.com/riverwm/river), a dynamic tiling wayland compositor.
 
-- [wayfire](https://wayfire.org), A modular and extensible wayland compositor. Available as [programs.wayfire](#opt-programs.wayfire.enable).
+[programs.wayfire](#opt-programs.wayfire.enable)
+: [wayfire](https://wayfire.org), A modular and extensible wayland compositor.
 
-- [mautrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html) A Matrix-WhatsApp puppeting bridge
+- [matrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html), a Matrix-WhatsApp puppeting bridge
 
-- [hddfancontrol](https://github.com/desbma/hddfancontrol), a service to regulate fan speeds based on hard drive temperature. Available as [services.hddfancontrol](#opt-services.hddfancontrol.enable).
+[services.hddfancontrol](#opt-services.hddfancontrol.enable)
+: [hddfancontrol](https://github.com/desbma/hddfancontrol), a service to regulate fan speeds based on hard drive temperature.
 
-- [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang. Available as [services.gotosocial](#opt-services.gotosocial.enable).
+[services.gotosocial](#opt-services.gotosocial.enable)
+: [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang.
 
-- [Castopod](https://castopod.org/), an open-source hosting platform made for podcasters who want to engage and interact with their audience. Available as [services.castopod](#opt-services.castopod.enable).
+[services.castopod](#opt-services.castopod.enable)
+: [Castopod](https://castopod.org/), an open-source hosting platform made for podcasters who want to engage and interact with their audience.
 
-- [Typesense](https://github.com/typesense/typesense), a fast, typo-tolerant search engine for building delightful search experiences. Available as [services.typesense](#opt-services.typesense.enable).
+[services.typesense](#opt-services.typesense.enable)
+: [Typesense](https://github.com/typesense/typesense), a fast, typo-tolerant search engine for building delightful search experiences.
 
-* [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew. Available as [programs.ns-usbloader](#opt-programs.ns-usbloader.enable).
+[programs.ns-usbloader](#opt-programs.ns-usbloader.enable)
+: [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew.
 
 - [Mobilizon](https://joinmobilizon.org/), a Fediverse platform for publishing events.
 
-- [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system. Available as [services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable).
+[services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable)
+: [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system.
 
-- [Prometheus MySQL exporter](https://github.com/prometheus/mysqld_exporter), a MySQL server exporter for Prometheus. Available as [services.prometheus.exporters.mysqld](#opt-services.prometheus.exporters.mysqld.enable).
+[services.prometheus.exporters.mysqld](#opt-services.prometheus.exporters.mysqld.enable)
+: [Prometheus MySQL exporter](https://github.com/prometheus/mysqld_exporter), a MySQL server exporter for Prometheus.
 
-- [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
+[services.sitespeed-io](#opt-services.sitespeed-io.enable)
+: [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites.
 
-- [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP, JMAP). Available as [services.stalwart-mail](#opt-services.stalwart-mail.enable).
+[services.stalwart-mail](#opt-services.stalwart-mail.enable)
+: [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP, JMAP).
 
-- [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and SIIT implementation, providing translation between IPv4 and IPv6. Available as [networking.jool.enable](#opt-networking.jool.enable).
+[networking.jool.enable](#opt-networking.jool.enable)
+: [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and SIIT implementation, providing translation between IPv4 and IPv6.
 
-- [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway. Available as [services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable) services.
+[services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable)
+: [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway.
 
-- [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler. Available as [services.pgbouncer](#opt-services.pgbouncer.enable).
+[services.pgbouncer](#opt-services.pgbouncer.enable)
+: [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler.
 
-- [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up. Available as [services.trust-dns](#opt-services.trust-dns.enable).
+[services.trust-dns](#opt-services.trust-dns.enable)
+: [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up.
 
 - [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
 
-- [ebusd](https://ebusd.eu), a daemon for handling communication with eBUS devices connected to a 2-wire bus system (“energy bus” used by numerous heating systems). Available as [services.ebusd](#opt-services.ebusd.enable).
+[services.ebusd](#opt-services.ebusd.enable)
+: [ebusd](https://ebusd.eu), a daemon for handling communication with eBUS devices connected to a 2-wire bus system (“energy bus” used by numerous heating systems).
 
-- [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html), atomically updates the host OS, container images, portable service images or other sources. Available as [systemd.sysupdate](opt-systemd.sysupdate).
+[systemd.sysupdate](opt-systemd.sysupdate)
+: [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html), atomically updates the host OS, container images, portable service images or other sources.
 
-- [eris-server](https://codeberg.org/eris/eris-go). [ERIS](https://eris.codeberg.page/) is an encoding for immutable storage and this server provides block exchange as well as content decoding over HTTP and through a FUSE file-system. Available as [services.eris-server](#opt-services.eris-server.enable).
+[services.eris-server](#opt-services.eris-server.enable)
+: [eris-server](https://codeberg.org/eris/eris-go). [ERIS](https://eris.codeberg.page/) is an encoding for immutable storage and this server provides block exchange as well as content decoding over HTTP and through a FUSE file-system.
 
-- hardware/infiniband.nix adds infiniband subnet manager support using an [opensm](https://github.com/linux-rdma/opensm) systemd-template service, instantiated on card guids. The module also adds kernel modules and cli tooling to help administrators debug and measure performance. Available as [hardware.infiniband.enable](#opt-hardware.infiniband.enable).
+[hardware.infiniband.enable](#opt-hardware.infiniband.enable)
+: `hardware/infiniband.nix` adds infiniband subnet manager support using an [opensm](https://github.com/linux-rdma/opensm) systemd-template service, instantiated on card guids. The module also adds kernel modules and cli tooling to help administrators debug and measure performance.
 
-- [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
-  Available as [services.honk](#opt-services.honk.enable).
+[services.honk](#opt-services.honk.enable)
+: [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
 
-- [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings) and the daemons are enabled at [services.nncp](#opt-services.nncp.caller.enable).
+[services.nncp](#opt-services.nncp.caller.enable)
+: [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings).
 
 - [tuxedo-rs](https://github.com/AaronErhardt/tuxedo-rs), Rust utilities for interacting with hardware from TUXEDO Computers.
 
-- [audiobookshelf](https://github.com/advplyr/audiobookshelf/), a self-hosted audiobook and podcast server. Available as [services.audiobookshelf](#opt-services.audiobookshelf.enable).
+[services.audiobookshelf](#opt-services.audiobookshelf.enable)
+: [audiobookshelf](https://github.com/advplyr/audiobookshelf/), a self-hosted audiobook and podcast server.
 
-- [ZITADEL](https://zitadel.com), a turnkey identity and access management platform. Available as [services.zitadel](#opt-services.zitadel.enable).
+[services.zitadel](#opt-services.zitadel.enable)
+: [ZITADEL](https://zitadel.com), a turnkey identity and access management platform.
 
-- [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client. Available as [services.netclient](#opt-services.netclient.enable).
+[services.netclient](#opt-services.netclient.enable)
+: [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client.
 
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
