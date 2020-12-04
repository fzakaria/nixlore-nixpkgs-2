From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] octoprint: sort propagatedBuildInputs
Date: Fri, 04 Dec 2020 20:12:38 +0000
Message-ID: <105913.patch.e82416909fe0@nixpkgs.nixlore.dev>
In-Reply-To: <105913@nixpkgs.nixlore.dev>
References: <105913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105913/commits/e82416909fe032ba5c263334cd36d519b2fba792
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix | 52 ++++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 71f40b6e681b..6babde028eca 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -98,43 +98,43 @@ let
               };
 
               propagatedBuildInputs = with super; [
-                octoprint-firmwarecheck
-                octoprint-filecheck
-                markupsafe
-                tornado
-                markdown
-                rsa
-                regex
+                blinker
+                cachelib
+                click
+                emoji
+                feedparser
+                filetype
                 flask
-                jinja2
-                flask_login
                 flask-babel
                 flask_assets
-                werkzeug
+                flask_login
+                frozendict
+                future
                 itsdangerous
-                cachelib
-                pyyaml
-                pyserial
+                jinja2
+                markdown
+                markupsafe
                 netaddr
-                watchdog
-                sarge
                 netifaces
-                pylru
+                octoprint-filecheck
+                octoprint-firmwarecheck
                 pkginfo
+                psutil
+                pylru
+                pyserial
+                pyyaml
+                regex
                 requests
+                rsa
+                sarge
                 semantic-version
-                psutil
-                click
-                feedparser
-                future
-                websocket_client
-                wrapt
-                emoji
-                frozendict
                 sentry-sdk
-                filetype
+                tornado
                 unidecode
-                blinker
+                watchdog
+                websocket_client
+                werkzeug
+                wrapt
                 zeroconf
               ] ++ lib.optionals stdenv.isDarwin [ py.pkgs.appdirs ];
 
