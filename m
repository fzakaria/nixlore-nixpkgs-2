From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/virtualization/kubevirt/default.nix
Date: Thu, 05 May 2022 23:07:24 +0000
Message-ID: <171734.patch.7b23aa3b8720@nixpkgs.nixlore.dev>
In-Reply-To: <171734@nixpkgs.nixlore.dev>
References: <171734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171734/commits/7b23aa3b87208d410d0ba7909c9fc6e3dbdde977
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/kubevirt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/virtualization/kubevirt/default.nix b/pkgs/tools/virtualization/kubevirt/default.nix
index 7209a5116605..999d5b3dfc1e 100644
--- a/pkgs/tools/virtualization/kubevirt/default.nix
+++ b/pkgs/tools/virtualization/kubevirt/default.nix
@@ -8,7 +8,6 @@
 buildGoModule rec {
   pname = "kubevirt";
   version = "0.52.0";
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "kubevirt";
