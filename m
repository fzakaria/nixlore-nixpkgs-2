From: "Adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgpiod: fix src hash
Date: Sun, 30 Jul 2023 20:42:58 +0000
Message-ID: <246252.patch.bc5fd40358eb@nixpkgs.nixlore.dev>
In-Reply-To: <246252@nixpkgs.nixlore.dev>
References: <246252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246252/commits/bc5fd40358eb13325c1f68c0e1f375f9cb147f9a
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgpiod/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
index a3cd7ea82d9e..cd3f4f48e08d 100644
--- a/pkgs/development/libraries/libgpiod/default.nix
+++ b/pkgs/development/libraries/libgpiod/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/snapshot/libgpiod-${version}.tar.gz";
-    sha256 = "sha256-M68o6YheNXZrDYu6u7pEvyPt2tXhTkVZD3Kv/AXYXA8=";
+    hash = "sha256-tu2lU1YWCo5zkG49SOlZ74EpZ4fXZJdbEPJX6WYGaOk=";
   };
 
   patches = [
