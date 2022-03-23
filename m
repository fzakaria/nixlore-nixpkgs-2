From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergerfs: 2.33.3 -> 2.33.4
Date: Wed, 23 Mar 2022 20:46:32 +0000
Message-ID: <165502.patch.8184a3a219c1@nixpkgs.nixlore.dev>
In-Reply-To: <165502@nixpkgs.nixlore.dev>
References: <165502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165502/commits/8184a3a219c196c55074ea1299a42a7e60598ae9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mergerfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
index 9a221dcfc2f6..6f34754d82ce 100644
--- a/pkgs/tools/filesystems/mergerfs/default.nix
+++ b/pkgs/tools/filesystems/mergerfs/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mergerfs";
-  version = "2.33.3";
+  version = "2.33.4";
 
   src = fetchFromGitHub {
     owner = "trapexit";
     repo = pname;
     rev = version;
-    sha256 = "sha256-hZA7AkFEuSHp84Zn+m9+VVr4UewbbzeQL1n2bkUOX0Y=";
+    sha256 = "sha256-YPL6j+oyZ6cZzEuQNdIuayHjj9spn7TqY5mu+yxP1fY=";
   };
 
   nativeBuildInputs = [
