From: "Cameron Dart" <cdart@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiio: from 0.21 -> 0.23
Date: Fri, 08 Apr 2022 06:08:02 +0000
Message-ID: <167826.patch.eaa4a1ac2c24@nixpkgs.nixlore.dev>
In-Reply-To: <167826@nixpkgs.nixlore.dev>
References: <167826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167826/commits/eaa4a1ac2c24b35905e3b13401f9d82514c3a451
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libiio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index e704076ab57a..db39b3591365 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libiio";
-  version = "0.21";
+  version = "0.23";
 
   outputs = [ "out" "lib" "dev" "python" ];
 
