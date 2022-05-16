From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] surelog: remove pkg from lib output
Date: Mon, 16 May 2022 04:46:22 +0000
Message-ID: <173225.patch.818b0025e4c3@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225/commits/818b0025e4c3952f6286bebdeb095ab60fea57f6
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index c1dc98351d17..fae27d33e937 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mv $out/lib/surelog/* $out/lib/
     rm -rf $out/lib/surelog
+    rm -rf $out/lib/pkg
   '';
 
   meta = {
