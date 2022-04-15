From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.pytorch: comment on why cudart
Date: Fri, 15 Apr 2022 03:02:53 +0000
Message-ID: <168745.patch.a632b81bc32a@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745/commits/a632b81bc32a7f4e4c21dd86c452cec649d67071
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 817dcd1b44d4..b0c213f10d7c 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -68,7 +68,7 @@ let
       cuda_cccl # <thrust/*>
       cuda_nvprof # <cuda_profiler_api.h>
       cuda_nvrtc
-      cuda_cudart
+      cuda_cudart # cuda_runtime.h
       libcublas
       libcufft
       libcusolver
