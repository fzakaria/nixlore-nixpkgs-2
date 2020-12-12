From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize: 3.8.7 -> 3.9.0
Date: Sat, 12 Dec 2020 09:23:09 +0000
Message-ID: <106726.patch.11edde693fd8@nixpkgs.nixlore.dev>
In-Reply-To: <106726@nixpkgs.nixlore.dev>
References: <106726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106726/commits/11edde693fd854c251ad66e53499c3f660aa4e1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 79c484586111..22cbf7053bc2 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -2,8 +2,8 @@
 
 buildGoModule rec {
   pname = "kustomize";
-  version = "3.8.7";
-  # rev is the 3.8.7 commit, mainly for kustomize version command output
+  version = "3.9.0";
+  # rev is the 3.9.0 commit, mainly for kustomize version command output
   rev = "ad092cc7a91c07fdf63a2e4b7f13fa588a39af4f";
 
   buildFlagsArray = let t = "sigs.k8s.io/kustomize/api/provenance"; in
@@ -17,13 +17,13 @@ buildGoModule rec {
     owner = "kubernetes-sigs";
     repo = pname;
     rev = "kustomize/v${version}";
-    sha256 = "1942cyaj6knf8mc3q2vcz6rqqc6lxdd6nikry9m0idk5l1b09x1m";
+    sha256 = "1nmp0x5iqlh7d4y16sv4ivymclsygq7a0id7bbx41ygv61d3gcig";
   };
 
   # avoid finding test and development commands
   sourceRoot = "source/kustomize";
 
-  vendorSha256 = "0y77ykfcbn4l0x85c3hb1lgjpy64kimx3s1qkn38gpmi4lphvkkl";
+  vendorSha256 = "03z9pz7xcg5nbic8dl6flmw5mjv559a5h7z0jgvsci19z34k0dj9";
 
   meta = with lib; {
     description = "Customization of kubernetes YAML configurations";
