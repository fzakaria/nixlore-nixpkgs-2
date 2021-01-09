From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] nvidia-container-toolkit: remove unused input
Date: Sat, 09 Jan 2021 15:05:23 +0000
Message-ID: <108862.patch.4cd4468144b1@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/4cd4468144b150e68dab9a7454f3ddc28b592353
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nvidia-container-toolkit/default.nix          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
index 19647bce6317..4276f71a409b 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchFromGitHub
 , buildGoModule
-, callPackage
 , makeWrapper
 , nvidia-container-runtime
 }:
