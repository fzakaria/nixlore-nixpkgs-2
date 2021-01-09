From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] nvidia-container-runtime: fix license
Date: Sat, 09 Jan 2021 15:05:21 +0000
Message-ID: <108862.patch.8f33bef20fd2@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/8f33bef20fd242c31537c45408357f266b83892e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nvidia-container-runtime/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/nvidia-container-runtime/default.nix b/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
index 9fe1920789a0..92717b988919 100644
--- a/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
@@ -65,7 +65,7 @@ buildGoPackage rec {
   meta = with lib; {
     homepage = "https://github.com/NVIDIA/nvidia-container-runtime";
     description = "NVIDIA container runtime";
-    license = licenses.bsd3;
+    license = licenses.asl20;
     platforms = platforms.linux;
     maintainers = with maintainers; [ cpcloud ];
   };
