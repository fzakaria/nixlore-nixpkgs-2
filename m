From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lief: enable on darwin
Date: Mon, 19 Sep 2022 00:53:16 +0000
Message-ID: <191863.patch.6e4e3252359f@nixpkgs.nixlore.dev>
In-Reply-To: <191863@nixpkgs.nixlore.dev>
References: <191863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191863/commits/6e4e3252359f07bd009b16849c24a56cf7c4b544
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lief/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
index f06c8e0e8997..0675ddf5d89c 100644
--- a/pkgs/development/libraries/lief/default.nix
+++ b/pkgs/development/libraries/lief/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     description = "Library to Instrument Executable Formats";
     homepage = "https://lief.quarkslab.com/";
     license = [ licenses.asl20 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.lassulus ];
   };
 }
