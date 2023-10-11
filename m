From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] 23.11 release notes: separate misc entries in 'New Services'
Date: Wed, 11 Oct 2023 15:46:31 +0000
Message-ID: <260467.patch.b1d161eec1d9@nixpkgs.nixlore.dev>
In-Reply-To: <260467@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467/commits/b1d161eec1d98370aa41b15d5e8808e5e5a7e366
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index aa9d5511b151..5e5c75e49625 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -48,8 +48,6 @@
 [programs.wayfire](#opt-programs.wayfire.enable)
 : [wayfire](https://wayfire.org), A modular and extensible wayland compositor.
 
-- [matrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html), a Matrix-WhatsApp puppeting bridge
-
 [services.hddfancontrol](#opt-services.hddfancontrol.enable)
 : [hddfancontrol](https://github.com/desbma/hddfancontrol), a service to regulate fan speeds based on hard drive temperature.
 
@@ -65,8 +63,6 @@
 [programs.ns-usbloader](#opt-programs.ns-usbloader.enable)
 : [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew.
 
-- [Mobilizon](https://joinmobilizon.org/), a Fediverse platform for publishing events.
-
 [services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable)
 : [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system.
 
@@ -91,8 +87,6 @@
 [services.trust-dns](#opt-services.trust-dns.enable)
 : [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up.
 
-- [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
-
 [services.ebusd](#opt-services.ebusd.enable)
 : [ebusd](https://ebusd.eu), a daemon for handling communication with eBUS devices connected to a 2-wire bus system (“energy bus” used by numerous heating systems).
 
@@ -111,8 +105,6 @@
 [services.nncp](#opt-services.nncp.caller.enable)
 : [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings).
 
-- [tuxedo-rs](https://github.com/AaronErhardt/tuxedo-rs), Rust utilities for interacting with hardware from TUXEDO Computers.
-
 [services.audiobookshelf](#opt-services.audiobookshelf.enable)
 : [audiobookshelf](https://github.com/advplyr/audiobookshelf/), a self-hosted audiobook and podcast server.
 
@@ -122,6 +114,16 @@
 [services.netclient](#opt-services.netclient.enable)
 : [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client.
 
+<!-- Find their modules and add them to the previous list -->
+miscellaneous
+: - [matrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html), a Matrix-WhatsApp puppeting bridge
+
+  - [Mobilizon](https://joinmobilizon.org/), a Fediverse platform for publishing events.
+
+  - [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
+
+  - [tuxedo-rs](https://github.com/AaronErhardt/tuxedo-rs), Rust utilities for interacting with hardware from TUXEDO Computers.
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `network-online.target` has been fixed to no longer time out for systems with `networking.useDHCP = true` and `networking.useNetworkd = true`.
