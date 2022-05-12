From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/64] treewide: fix additional misspellings
Date: Thu, 12 May 2022 06:18:10 +0000
Message-ID: <172663.patch.3cd83d1af7bc@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/3cd83d1af7bc46325e401e85a0d70a60dc2cfb6e
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix                 | 2 +-
 nixos/modules/services/networking/biboumi.nix             | 4 ++--
 nixos/modules/services/networking/consul.nix              | 2 +-
 nixos/modules/services/networking/epmd.nix                | 2 +-
 nixos/modules/services/networking/pleroma.nix             | 2 +-
 nixos/modules/services/networking/prosody.nix             | 2 +-
 nixos/modules/services/torrent/deluge.nix                 | 2 +-
 nixos/modules/services/x11/imwheel.nix                    | 2 +-
 pkgs/desktops/gnome/extensions/system-monitor/default.nix | 2 +-
 pkgs/development/tools/go-motion/default.nix              | 2 +-
 10 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index ae5097c54424..ed3535052adc 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -228,7 +228,7 @@ in
           "}
         '';
       "nut/upssched.conf".source = cfg.schedulerRules;
-      # These file are containing private informations and thus should not
+      # These file are containing private information and thus should not
       # be stored inside the Nix store.
       /*
       "nut/upsd.conf".source = "";
diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index 3f46b95eaf0c..b76f099accb8 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -45,7 +45,7 @@ in
             default = "/etc/ssl/certs/ca-certificates.crt";
             description = ''
               Specifies which file should be used as the list of trusted CA
-              when negociating a TLS session.
+              when negotiating a TLS session.
             '';
           };
           options.db_name = mkOption {
@@ -111,7 +111,7 @@ in
             description = ''
               A directory that should contain the policy files,
               used to customize Botan’s behaviour
-              when negociating the TLS connections with the IRC servers.
+              when negotiating the TLS connections with the IRC servers.
             '';
           };
           options.port = mkOption {
diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index cb53cc01f52d..24ffe202cbda 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -142,7 +142,7 @@ in
         };
 
         consulAddr = mkOption {
-          description = "Consul api listening adddress";
+          description = "Consul api listening address";
           default = "localhost:8500";
           type = types.str;
         };
diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
index 75d78476e578..1fcc88ccb925 100644
--- a/nixos/modules/services/networking/epmd.nix
+++ b/nixos/modules/services/networking/epmd.nix
@@ -32,7 +32,7 @@ in
         default = "[::]:4369";
         description = ''
           the listenStream used by the systemd socket.
-          see https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream= for more informations.
+          see https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream= for more information.
           use this to change the port epmd will run on.
           if not defined, epmd will use "[::]:4369"
         '';
diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index 9b8382392c0a..503dc76e2af0 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -52,7 +52,7 @@ in {
           the right place to store any secret
 
           Have a look to Pleroma section in the NixOS manual for more
-          informations.
+          information.
           '';
       };
 
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 81a51c464fa2..fc5f0d29ac21 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -712,7 +712,7 @@ in
 
           Having a server not XEP-0423-compliant might make your XMPP
           experience terrible. See the NixOS manual for further
-          informations.
+          information.
 
           If you know what you're doing, you can disable this warning by
           setting config.services.prosody.xmppComplianceSuite to false.
diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index b694cbc97aa3..d81b6cda3434 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -117,7 +117,7 @@ in {
             when <option>services.deluge.declarative</option> is set to
             <literal>true</literal>.
             See <link xlink:href="https://dev.deluge-torrent.org/wiki/UserGuide/Authentication"/> for
-            more informations.
+            more information.
           '';
         };
 
diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
index ae990141a502..eacb82b7756e 100644
--- a/nixos/modules/services/x11/imwheel.nix
+++ b/nixos/modules/services/x11/imwheel.nix
@@ -38,7 +38,7 @@ in
             /etc/X11/imwheelrc is generated based on this config
             which means this config is global for all users.
             See <link xlink:href="http://imwheel.sourceforge.net/imwheel.1.html">offical man pages</link>
-            for more informations.
+            for more information.
           '';
         };
       };
diff --git a/pkgs/desktops/gnome/extensions/system-monitor/default.nix b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
index 216a1d4c77de..834d35c3420f 100644
--- a/pkgs/desktops/gnome/extensions/system-monitor/default.nix
+++ b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "Display system informations in gnome shell status bar";
+    description = "Display system information in gnome shell status bar";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ andersk ];
     homepage = "https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet";
diff --git a/pkgs/development/tools/go-motion/default.nix b/pkgs/development/tools/go-motion/default.nix
index d06f6e5acd17..822a29588ea7 100644
--- a/pkgs/development/tools/go-motion/default.nix
+++ b/pkgs/development/tools/go-motion/default.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
     longDescription = ''
       Motion is a tool that was designed to work with editors. It is providing
       contextual information for a given offset(option) from a file or
-      directory of files. Editors can use these informations to implement
+      directory of files. Editors can use this information to implement
       navigation, text editing, etc... that are specific to a Go source code.
 
       It's optimized and created to work with vim-go, but it's designed to work
