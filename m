From: =?utf-8?q?Anger_J=C3=A9r=C3=A9my?= <angerj.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpv: 0.8.1 -> 0.8.2
Date: Sun, 11 Jun 2023 18:33:04 +0000
Message-ID: <237231.patch.a7c4dc5de24b@nixpkgs.nixlore.dev>
In-Reply-To: <237231@nixpkgs.nixlore.dev>
References: <237231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237231/commits/a7c4dc5de24b3c4b792ddcc8632b0cec07e26354
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vpv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/vpv/default.nix b/pkgs/applications/graphics/vpv/default.nix
index 724dd25f8f88..b02d35f93ad9 100644
--- a/pkgs/applications/graphics/vpv/default.nix
+++ b/pkgs/applications/graphics/vpv/default.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpv";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "kidanger";
     repo = "vpv";
     rev = "v${finalAttrs.version}";
-    sha256 = "0cphgq1pqmwrjdmq524j5y522iaq6yhp2dpjdv0a3f9558dayxix";
+    sha256 = "sha256-mlBceYMfsAE7MI6J7xnkJHBJ8RInePooXH5YW9I47YM=";
   };
 
   cargoRoot = "src/fuzzy-finder";
