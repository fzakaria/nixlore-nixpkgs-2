From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_9: 1.9.0 -> 1.9.2
Date: Mon, 17 Jul 2023 18:39:44 +0000
Message-ID: <244025.patch.3eea344be3af@nixpkgs.nixlore.dev>
In-Reply-To: <244025@nixpkgs.nixlore.dev>
References: <244025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244025/commits/3eea344be3afdea61111702fe0e6b6c27568e60e
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 8fe6748c08f6..48dd456bcb2f 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -279,8 +279,8 @@ rec {
   };
 
   crystal_1_9 = generic {
-    version = "1.9.0";
-    sha256 = "sha256-FFpAL1U8WtfwDCLaUP+axSnJlGaKp/jzBs54rit9T2A=";
+    version = "1.9.2";
+    sha256 = "sha256-M1oUFs7/8ljszga3StzLOLM1aA4fSfVPQlsbuDHGd84=";
     binary = binaryCrystal_1_2;
   };
 
