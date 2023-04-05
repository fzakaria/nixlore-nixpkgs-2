From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Remove ldflags
Date: Wed, 05 Apr 2023 19:16:19 +0000
Message-ID: <224858.patch.1a55bc4b9e23@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/1a55bc4b9e23ce00578b7584ad4ad49e220172dc
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalingo/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
index e3ca12c3f0b5..bf13e4c1f854 100644
--- a/pkgs/development/tools/scalingo/default.nix
+++ b/pkgs/development/tools/scalingo/default.nix
@@ -13,11 +13,6 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  ldflags = [
-    "-w"
-    "-s"
-  ];
-
   preConfigure = ''
     export HOME=$TMPDIR
   '';
