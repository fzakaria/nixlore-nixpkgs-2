From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cope: fix version number
Date: Tue, 31 Aug 2021 15:50:08 +0000
Message-ID: <136306.patch.379f030887d6@nixpkgs.nixlore.dev>
In-Reply-To: <136306@nixpkgs.nixlore.dev>
References: <136306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136306/commits/379f030887d67a2bd610e95ef402a016a0a89d78
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
index 326dc7923af4..ffa25ba9530b 100644
--- a/pkgs/tools/misc/cope/default.nix
+++ b/pkgs/tools/misc/cope/default.nix
@@ -2,7 +2,7 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "cope";
-  version = "unstable-2021-01-29";
+  version = "unstable-2015-01-29";
 
   src = fetchFromGitHub {
     owner = "lotrfan";
