From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.64.0 -> 1.64.1
Date: Wed, 09 Feb 2022 12:10:24 +0000
Message-ID: <158775.patch.9f96bf9bedac@nixpkgs.nixlore.dev>
In-Reply-To: <158775@nixpkgs.nixlore.dev>
References: <158775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158775/commits/9f96bf9bedacc319a400e05288b0e09eef84facd
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index d307db0b1b5f..ba8971510d63 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -14,17 +14,17 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0nszdd3bmixspv9wc837l9ibs996kr92awpnhx0c00mh823id9g8";
-    x86_64-darwin = "0fvxlkgsr19rwbjlqqsql7rb1ah15svr4bd9zwxg0xv23q51xadc";
-    aarch64-linux = "0037k2iv8cg45rx8sprm3zdj0ai76xn2l4ynij0hp7s2sh947d4s";
-    aarch64-darwin = "0z3zrd90cxh892g5n5ga8xxwczfqd03lcnhz8b8k0lh2l9321inc";
-    armv7l-linux = "193b560pvznkwk58bhqbr3jgbwx26vg26s5sqaibcw3z41v58a3c";
+    x86_64-linux = "03mzga05yphlcfzw1mll07fgv9jwl43vlzvsbammq0zx4i67i46a";
+    x86_64-darwin = "1g9y19pashr4jrb74mgs5cs2861jaqb7wqb609cbgbl34fdljxss";
+    aarch64-linux = "1hk637f0hc4bakgzajp46kxfqwh9swsphra5xk85xndmgvgnmq5c";
+    aarch64-darwin = "1bvn6gdm775khys31z07div5bs2zyhgfclv8kxf0ph60svdbbws5";
+    armv7l-linux = "1lj1xlfc438jgwyxim6l4bp1ps317bjlaxcya2ly4f6h4cbj3521";
   }.${system};
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.64.0";
+    version = "1.64.1";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
