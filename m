From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/build-managers/waf/default.nix
Date: Fri, 15 Oct 2021 23:48:31 +0000
Message-ID: <141821.patch.ad17084b7f16@nixpkgs.nixlore.dev>
In-Reply-To: <141821@nixpkgs.nixlore.dev>
References: <141821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141821/commits/ad17084b7f163938037fdc4f97cac1be92f3b3fb
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/waf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
index 2b1b265198ea..65ea525d5afa 100644
--- a/pkgs/development/tools/build-managers/waf/default.nix
+++ b/pkgs/development/tools/build-managers/waf/default.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation rec {
     install -D waf $out/bin/waf
   '';
 
-  # Avoid regressions to cross-compiling
   strictDeps = true;
 
   meta = with lib; {
