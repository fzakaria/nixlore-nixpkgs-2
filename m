From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/development/libraries/libutp/default.nix
Date: Sat, 24 Apr 2021 10:39:40 +0000
Message-ID: <120512.patch.ae5731ec6427@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/ae5731ec64274fb27d00281e1debbab7417a3e07
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
index d9bad19b5712..6c09e3f61c61 100644
--- a/pkgs/development/libraries/libutp/default.nix
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "bittorrent";
     repo = pname;
     rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
-    sha256 = "0z94v27c4aki4giq7551g1gnycxvi2inm2rfjmzqkc34w0n9kyqa";
+    sha256 = "0yaiqksimnhwh14kmsq4kcyq6662b4ask36ni6p5n14dbyq1h2s6";
   };
 
   nativeBuildInputs = [ cmake ];
