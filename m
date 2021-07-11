From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 2.5.3 -> 3.0.5
Date: Sun, 11 Jul 2021 06:00:57 +0000
Message-ID: <129911.patch.b5aa003ef7e6@nixpkgs.nixlore.dev>
In-Reply-To: <129911@nixpkgs.nixlore.dev>
References: <129911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129911/commits/b5aa003ef7e6546ea4a13286668ceb3ea8e02f52
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
index dc8004d8f481..5ab3fc0e0700 100644
--- a/pkgs/development/libraries/openexr/default.nix
+++ b/pkgs/development/libraries/openexr/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "2.5.3";
+  version = "3.0.5";
 
   outputs = [ "bin" "dev" "out" "doc" ];
 
