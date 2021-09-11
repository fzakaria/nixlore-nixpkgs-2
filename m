From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/cni/plugin-flannel.nix
Date: Sat, 11 Sep 2021 17:34:13 +0000
Message-ID: <137412.patch.8d589ee914ce@nixpkgs.nixlore.dev>
In-Reply-To: <137412@nixpkgs.nixlore.dev>
References: <137412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137412/commits/8d589ee914ce31558fbfcf4659c2e8c914403bdc
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/cni/plugin-flannel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/cni/plugin-flannel.nix b/pkgs/applications/networking/cluster/cni/plugin-flannel.nix
index 612b27b68c33..69a4718d6039 100644
--- a/pkgs/applications/networking/cluster/cni/plugin-flannel.nix
+++ b/pkgs/applications/networking/cluster/cni/plugin-flannel.nix
@@ -2,7 +2,7 @@
 
 buildGoModule {
   pname = "cni-plugin-flannel";
-  version = "20210910";
+  version = "unstable-2021-09-10";
 
   src = fetchFromGitHub {
     owner = "flannel-io";
