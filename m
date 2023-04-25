From: "Basti" <sebastian@swsnr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update github owner and URL for mdcat
Date: Tue, 25 Apr 2023 09:56:42 +0000
Message-ID: <228116.patch.aa0f0fe84f78@nixpkgs.nixlore.dev>
In-Reply-To: <228116@nixpkgs.nixlore.dev>
References: <228116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228116/commits/aa0f0fe84f781f67f5a2bd7577539fa3aa9bed93
X-GitHub-Login: swsnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed my Github account a while ago.
---
 pkgs/tools/text/mdcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
index b3b3c218634b..0fdfae133024 100644
--- a/pkgs/tools/text/mdcat/default.nix
+++ b/pkgs/tools/text/mdcat/default.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
   version = "2.0.2";
 
   src = fetchFromGitHub {
-    owner = "lunaryorn";
+    owner = "swsnr";
     repo = "mdcat";
     rev = "mdcat-${version}";
     sha256 = "sha256-JevndaSGeIzLV/h4ljUwx6vL60aKWYzmKWOgQDPMAaA=";
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "cat for markdown";
-    homepage = "https://github.com/lunaryorn/mdcat";
+    homepage = "https://github.com/swsnr/mdcat";
     license = with licenses; [ mpl20 ];
     maintainers = with maintainers; [ SuperSandro2000 ];
   };
