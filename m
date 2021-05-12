From: "erikbackman" <erikbackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] (numworks-epsilon): Correct description
Date: Wed, 12 May 2021 19:53:25 +0000
Message-ID: <122760.patch.3cc847da5011@nixpkgs.nixlore.dev>
In-Reply-To: <122760@nixpkgs.nixlore.dev>
References: <122760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122760/commits/3cc847da50117ebc06401816d702ddbdb4960c3d
X-GitHub-Login: erikbackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/numworks-epsilon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
index 9ec41386da5b..abd6c1b0bd26 100644
--- a/pkgs/applications/science/math/numworks-epsilon/default.nix
+++ b/pkgs/applications/science/math/numworks-epsilon/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Emulator for Epsilon, a High-performance graphing calculator operating system";
+    description = "Simulator for Epsilon, a High-performance graphing calculator operating system";
     homepage = "https://numworks.com/";
     license = licenses.cc-by-nc-sa-40;
     maintainers = with maintainers; [ erikbackman ];
