From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] set version 1.10
Date: Fri, 01 Oct 2021 16:23:51 +0000
Message-ID: <140161.patch.d9caba2db5e2@nixpkgs.nixlore.dev>
In-Reply-To: <140161@nixpkgs.nixlore.dev>
References: <140161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140161/commits/d9caba2db5e2b31c9b963c7694abe20befbdae54
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthieu Coudron <teto@users.noreply.github.com>
---
 pkgs/tools/text/rpl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
index 1de0666e985f..ee2fcd72ca9a 100644
--- a/pkgs/tools/text/rpl/default.nix
+++ b/pkgs/tools/text/rpl/default.nix
@@ -7,7 +7,7 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "rpl";
-  version = builtins.substring 0 7 rev;
+  version = "1.10";
 
   # Tests not included in pip package.
   doCheck = false;
