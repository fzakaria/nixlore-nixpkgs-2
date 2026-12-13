From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda-bindings: 12.9.7 -> 12.9.11
Date: Sun, 13 Dec 2026 14:27:16 +0000
Message-ID: <601876.patch.3100b2a3abd1@nixpkgs.nixlore.dev>
In-Reply-To: <601876@nixpkgs.nixlore.dev>
References: <601876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601876/commits/3100b2a3abd14bfc0452a077abbd8090edc25e08
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/v12.9.7...v12.9.11

Changelog: https://github.com/NVIDIA/cuda-python/compare/v12.9.7...v12.9.11
---
 pkgs/development/python-modules/cuda-bindings/12_9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/12_9.nix b/pkgs/development/python-modules/cuda-bindings/12_9.nix
index 9578583e75b4..0d5f75827b27 100644
--- a/pkgs/development/python-modules/cuda-bindings/12_9.nix
+++ b/pkgs/development/python-modules/cuda-bindings/12_9.nix
@@ -3,8 +3,8 @@
   cudaLibPaths,
 }:
 {
-  version = "12.9.7";
-  sourceHash = "sha256-782NIynBe3YiBozwt6c/K60wOXwEJlRllLXyC9+XQLc=";
+  version = "12.9.11";
+  sourceHash = "sha256-2ITFNF/DqrXORH9wVzlBQZIelqebPniR2uqW2RnSMRQ=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_12_9.patch {
     inherit (cudaLibPaths)
