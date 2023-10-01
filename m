From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsv: 0.3.7-alpha -> 0.3.8-alpha
Date: Sun, 01 Oct 2023 19:27:34 +0000
Message-ID: <258460.patch.f75342f2d9fa@nixpkgs.nixlore.dev>
In-Reply-To: <258460@nixpkgs.nixlore.dev>
References: <258460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258460/commits/f75342f2d9fa0dd69e10d08ecc332db2ea8eb2c2
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/liquidaty/zsv/compare/v0.3.7-alpha...0.3.8-alpha

Changelog: https://github.com/liquidaty/zsv/releases/tag/v0.3.8-alpha
---
 pkgs/development/tools/zsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zsv/default.nix b/pkgs/development/tools/zsv/default.nix
index 64782c225237..d9575d92bb38 100644
--- a/pkgs/development/tools/zsv/default.nix
+++ b/pkgs/development/tools/zsv/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zsv";
-  version = "0.3.7-alpha";
+  version = "0.3.8-alpha";
 
   src = fetchFromGitHub {
     owner = "liquidaty";
     repo = "zsv";
     rev = "v${version}";
-    hash = "sha256-1eyGy6StFKFisyxTV9EuAwV1ZhuGnN0/STwVo/xmXNw=";
+    hash = "sha256-+6oZvMlfLVTDLRlqOpgdZP2YxT6Zlt13wBMFlryBrXY=";
   };
 
   nativeBuildInputs = [ perl ];
