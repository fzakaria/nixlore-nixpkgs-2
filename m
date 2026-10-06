From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlementine: 1.4.2 -> 1.6.0
Date: Tue, 06 Oct 2026 06:40:29 +0000
Message-ID: <570783.patch.f839b3dfcd4e@nixpkgs.nixlore.dev>
In-Reply-To: <570783@nixpkgs.nixlore.dev>
References: <570783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570783/commits/f839b3dfcd4e5c1ffe406ba49dbdedc4ce3a4eda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlementine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlementine/package.nix b/pkgs/by-name/ql/qlementine/package.nix
index 683162e95beb..e39501e0869d 100644
--- a/pkgs/by-name/ql/qlementine/package.nix
+++ b/pkgs/by-name/ql/qlementine/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qlementine";
-  version = "1.4.2";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "oclero";
     repo = "qlementine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QDU+9nWt08v0IOwB+izKXNGfXNlbuP8cg8csCmWATLI=";
+    hash = "sha256-kxhllaxdwXQt/cwbkaepdnREUKRboqJAycGoHZTYCUY=";
   };
 
   nativeBuildInputs = [ cmake ];
