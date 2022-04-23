From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dfeet: add teams.gnome.members to maintainers
Date: Sat, 23 Apr 2022 13:21:24 +0000
Message-ID: <169948.patch.1976ab0a528e@nixpkgs.nixlore.dev>
In-Reply-To: <169948@nixpkgs.nixlore.dev>
References: <169948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169948/commits/1976ab0a528e082512cc5048970b7a9e691fb177
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/d-feet/default.nix | 1 +
 pkgs/tools/networking/sstp/default.nix         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/d-feet/default.nix b/pkgs/development/tools/misc/d-feet/default.nix
index 1c6de2149f76..d105dd61665b 100644
--- a/pkgs/development/tools/misc/d-feet/default.nix
+++ b/pkgs/development/tools/misc/d-feet/default.nix
@@ -89,5 +89,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://wiki.gnome.org/Apps/DFeet";
     platforms = platforms.linux;
     license = licenses.gpl2;
+    maintainers = teams.gnome.members;
   };
 }
diff --git a/pkgs/tools/networking/sstp/default.nix b/pkgs/tools/networking/sstp/default.nix
index 8ddb27238bc1..77f86458ad15 100644
--- a/pkgs/tools/networking/sstp/default.nix
+++ b/pkgs/tools/networking/sstp/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     description = "SSTP client for Linux";
     homepage = "http://sstp-client.sourceforge.net/";
     platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
     license = licenses.gpl2Plus;
   };
 }
