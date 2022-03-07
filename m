From: "ciferkey" <ciferkey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytmdesktop: 1.13.0 -> 1.16.0
Date: Mon, 07 Mar 2022 01:40:05 +0000
Message-ID: <163081.patch.fa76b2f84970@nixpkgs.nixlore.dev>
In-Reply-To: <163081@nixpkgs.nixlore.dev>
References: <163081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163081/commits/fa76b2f8497036d89c8be01cf9705dfdd6c19509
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ytmdesktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ytmdesktop/default.nix b/pkgs/applications/audio/ytmdesktop/default.nix
index be2b85199b7b..754d76bca83d 100644
--- a/pkgs/applications/audio/ytmdesktop/default.nix
+++ b/pkgs/applications/audio/ytmdesktop/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "ytmdesktop";
-  version = "1.13.0";
+  version = "1.16.0";
   name = "${pname}-${version}";
 
   src = fetchurl {
