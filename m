From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bees: 0.6.2 -> 0.6.3
Date: Sun, 11 Oct 2020 16:38:58 +0000
Message-ID: <100257.patch.2bfb54582b17@nixpkgs.nixlore.dev>
In-Reply-To: <100257@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257/commits/2bfb54582b170b2f4c21ab7c5671b67f55ce48a3
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bees/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
index e87cecbf8fd3..889121e5dc4e 100644
--- a/pkgs/tools/filesystems/bees/default.nix
+++ b/pkgs/tools/filesystems/bees/default.nix
@@ -2,8 +2,8 @@
 
 let
 
-  version = "0.6.2";
-  sha256 = "05niv9rivd3j3cwcx3n3vjr85wr0l5i76giq9n54d2vdwmn8qjib";
+  version = "0.6.3";
+  sha256 = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";
 
   bees = stdenv.mkDerivation {
     pname = "bees";
