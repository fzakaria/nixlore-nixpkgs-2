From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bcachefs-tools: unstable-2022-09-28 -> unstable-2022-10-12
Date: Mon, 17 Oct 2022 21:03:55 +0000
Message-ID: <196466.patch.5f3150faf16e@nixpkgs.nixlore.dev>
In-Reply-To: <196466@nixpkgs.nixlore.dev>
References: <196466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196466/commits/5f3150faf16ea37287f37096564cc383c74bf6d9
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 4e52a1d9e567..83cd4ae1d8f7 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "bcachefs-tools";
-  version = "unstable-2022-09-28";
+  version = "unstable-2022-10-12";
 
   src = fetchFromGitHub {
     owner = "koverstreet";
     repo = "bcachefs-tools";
-    rev = "99caca2c70f312c4a2504a7e7a9c92a91426d885";
-    sha256 = "sha256-9bFTBFkQq8SvhYa9K4+MH2zvKZviNaq0sFWoeGgch7g=";
+    rev = "3165f53b28b87b3c46c95763bae5e40a29166e2e";
+    sha256 = "sha256-9p1/ZbRIbH5qSXQpQk89VtesBZ/ClR21CWAVJ+DKWQQ=";
   };
 
   postPatch = ''
