From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] openimagedenoise_1_2_x: mark broken for x86_64
Date: Mon, 30 May 2022 20:42:23 +0000
Message-ID: <175520.patch.9aeb29e914c3@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/9aeb29e914c3c20da9286de605f7053069795f50
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openimagedenoise/1_2_x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openimagedenoise/1_2_x.nix b/pkgs/development/libraries/openimagedenoise/1_2_x.nix
index 10f6abd79ef8..1cfc984b7d1b 100644
--- a/pkgs/development/libraries/openimagedenoise/1_2_x.nix
+++ b/pkgs/development/libraries/openimagedenoise/1_2_x.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ tbb ];
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     homepage = "https://openimagedenoise.github.io";
     description = "High-Performance Denoising Library for Ray Tracing";
     license = licenses.asl20;
