From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! clew: init at 0.10
Date: Tue, 05 Apr 2022 01:32:11 +0000
Message-ID: <167259.patch.02719ca8d5fc@nixpkgs.nixlore.dev>
In-Reply-To: <167259@nixpkgs.nixlore.dev>
References: <167259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167259/commits/02719ca8d5fc36373131c674a44d76b153d9bb01
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencl-clew/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencl-clew/default.nix b/pkgs/development/libraries/opencl-clew/default.nix
index 94d5dca927ef..67f4e66245ca 100644
--- a/pkgs/development/libraries/opencl-clew/default.nix
+++ b/pkgs/development/libraries/opencl-clew/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation {
     changelog = "https://github.com/martijnberger/clew/releases/tag/${version}";
     description = "The OpenCL Extension Wrangler Library";
     homepage = "https://github.com/martijnberger/clew";
-    paltforms = lib.platforms.linux; # upstream mentions windows and darwin support too
+    platforms = lib.platforms.linux; # upstream mentions windows and darwin support too
   };
 }
