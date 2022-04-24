From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: bazel_3 -> bazel_4
Date: Sun, 24 Apr 2022 09:22:31 +0000
Message-ID: <170069.patch.dfc820aa3351@nixpkgs.nixlore.dev>
In-Reply-To: <170069@nixpkgs.nixlore.dev>
References: <170069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170069/commits/dfc820aa3351433c066e03be020a2bceb6f05644
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c93ca619777d..20f8d30fbfa3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14748,7 +14748,7 @@ with pkgs;
 
   bam = callPackage ../development/tools/build-managers/bam {};
 
-  bazel = bazel_3;
+  bazel = bazel_4;
 
   bazel_0 = bazel_0_26;
 
