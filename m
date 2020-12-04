From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] staruml: mark broken cause it is packaged incorrectly
Date: Fri, 04 Dec 2020 08:54:19 +0000
Message-ID: <105855.patch.e72bc93d5d02@nixpkgs.nixlore.dev>
In-Reply-To: <105855@nixpkgs.nixlore.dev>
References: <105855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105855/commits/e72bc93d5d024ea8d8f792c28531e0fe6bcfe8ce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/staruml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index 90c3c696526d..3ae61ece8a63 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -51,5 +51,7 @@ stdenv.mkDerivation rec {
     homepage = "http://staruml.io/";
     license = licenses.unfree;
     platforms = [ "i686-linux" "x86_64-linux" ];
+    # incorrectly packaged
+    broken = true;
   };
 }
