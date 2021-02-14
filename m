From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize: 3.10.0 -> 4.0.0
Date: Sun, 14 Feb 2021 03:19:51 +0000
Message-ID: <113075.patch.767d8e975aa2@nixpkgs.nixlore.dev>
In-Reply-To: <113075@nixpkgs.nixlore.dev>
References: <113075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113075/commits/767d8e975aa238148884eaf41a77f6d7d2acfaf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index f658995fe901..745a314ca0ea 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "kustomize";
-  version = "3.10.0";
+  version = "4.0.0";
   # rev is the 3.9.3 commit, mainly for kustomize version command output
   rev = "602ad8aa98e2e17f6c9119e027a09757e63c8bec";
 
@@ -17,13 +17,13 @@ buildGoModule rec {
     owner = "kubernetes-sigs";
     repo = pname;
     rev = "kustomize/v${version}";
-    sha256 = "1qr0mi83df8d9qd2svyr1h26pg97qi67nnygrkydnp8an28k48hi";
+    sha256 = "sha256-R/JIK5OJ4sg9/yYga3nBiuy4c4ByOx/NsLi/y9MeXzo=";
   };
 
   # avoid finding test and development commands
   sourceRoot = "source/kustomize";
 
-  vendorSha256 = "0p2j8mm7jpladpm6v3451g38n5bax0g368dk5h5r5gmkr6srxdy4";
+  vendorSha256 = "sha256-MIVN1sRm5Y83tJTpGm0wCFV2xJU+vv7pHBm06JjUThU=";
 
   meta = with lib; {
     description = "Customization of kubernetes YAML configurations";
