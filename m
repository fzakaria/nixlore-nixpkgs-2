From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaxg: Removed unstable from name
Date: Wed, 24 Jun 2020 13:07:00 +0000
Message-ID: <91406.patch.ee19e71c3f3d@nixpkgs.nixlore.dev>
In-Reply-To: <91406@nixpkgs.nixlore.dev>
References: <91406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91406/commits/ee19e71c3f3def56871adcea22d89c00fdbde957
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/yaxg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/yaxg/default.nix b/pkgs/tools/graphics/yaxg/default.nix
index 094ec2d5bc49..0f483ab686f7 100644
--- a/pkgs/tools/graphics/yaxg/default.nix
+++ b/pkgs/tools/graphics/yaxg/default.nix
@@ -3,7 +3,7 @@
 
 stdenv.mkDerivation rec {
   pname = "yaxg";
-  version = "unstable-2018-05-03";
+  version = "2018-05-03";
 
   src = fetchFromGitHub {
     owner = "DanielFGray";
