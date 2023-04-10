From: "kiber_ogur4ik" <abrew1330@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-jellyfin: 1.0.2 -> 1.0.4
Date: Mon, 10 Apr 2023 15:28:16 +0000
Message-ID: <225590.patch.4de46dc379ad@nixpkgs.nixlore.dev>
In-Reply-To: <225590@nixpkgs.nixlore.dev>
References: <225590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225590/commits/4de46dc379ad93e5dc9d2d853c831e4d21c1aee1
X-GitHub-Login: kiberOgur4ik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/jellyfin.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
index 7790380f9b76..12d9015da433 100644
--- a/pkgs/applications/audio/mopidy/jellyfin.nix
+++ b/pkgs/applications/audio/mopidy/jellyfin.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mopidy-jellyfin";
-  version = "1.0.2";
+  version = "1.0.4";
 
   src = python3Packages.fetchPypi {
     inherit version;
     pname = "Mopidy-Jellyfin";
-    sha256 = "0j7v5xx3c401r5dw1sqm1n2263chjga1d3ml85rg79hjhhhacy75";
+    sha256 = "";
   };
 
   propagatedBuildInputs = [ mopidy python3Packages.unidecode python3Packages.websocket-client ];
@@ -23,3 +23,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = [ maintainers.pstn ];
   };
 }
+
