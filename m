From: "Marc Jakobi" <mrcjkb89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/misc/ranger/default.nix
Date: Mon, 25 Apr 2022 21:30:20 +0000
Message-ID: <170328.patch.73bc03cdc50d@nixpkgs.nixlore.dev>
In-Reply-To: <170328@nixpkgs.nixlore.dev>
References: <170328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170328/commits/73bc03cdc50daacde984293a7ff3208fa7707f53
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply PR suggestion

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/ranger/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 2739603edcdd..8042b4c1f13b 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -2,7 +2,8 @@
 , imagePreviewSupport ? true
 , neoVimSupport ? true
 , improvedEncodingDetection ? true
-, rightToLeftTextSupport ? false}:
+, rightToLeftTextSupport ? false
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "ranger";
