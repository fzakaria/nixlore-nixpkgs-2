From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cnping: unstable-2021-04-04 -> unstable-2023-01-26
Date: Tue, 14 Feb 2023 23:58:57 +0000
Message-ID: <216398.patch.424ae3eceaa1@nixpkgs.nixlore.dev>
In-Reply-To: <216398@nixpkgs.nixlore.dev>
References: <216398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216398/commits/424ae3eceaa143a9f0b1a54d869f0d555ba32652
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cnping/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/cnping/default.nix b/pkgs/tools/networking/cnping/default.nix
index 0a7aed4fcb5d..f7ba1de9df9c 100644
--- a/pkgs/tools/networking/cnping/default.nix
+++ b/pkgs/tools/networking/cnping/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cnping";
-  version = "unstable-2021-04-04";
+  version = "unstable-2023-01-26";
 
   src = fetchFromGitHub {
     owner = "cntools";
     repo = "cnping";
-    rev = "6b89363e6b79ecbf612306d42a8ef94a5a2f756a";
-    sha256 = "sha256-E3Wm5or6C4bHq7YoyaEbtDwyd+tDVYUOMeQrprlmL4A=";
+    rev = "16ee54ac8a6630a778aa1d1354c4303a70ca56eb";
+    sha256 = "sha256-AR96vww1LP1hJ1L3U8+Wtkc4GYYA88SIKcWhu+CWv+A=";
     fetchSubmodules = true;
   };
 
