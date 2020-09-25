From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.49.1 -> 1.49.2
Date: Fri, 25 Sep 2020 00:07:43 +0000
Message-ID: <98694.patch.fb2d794cc605@nixpkgs.nixlore.dev>
In-Reply-To: <98694@nixpkgs.nixlore.dev>
References: <98694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98694/commits/fb2d794cc6057cb2474d02b8dfbdd885ea8e4a10
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index a99cba67d3cf..c9c931a818e9 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -11,8 +11,8 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1kgvwcwkdvywsiyg86srfzcq6jcas6hyi9ds4qvndsnd64j0fgkn";
-    x86_64-darwin = "03jci05psxkknpjrrgjpdxsii2xyf5cfpkhrp5nnfafb5acfvs1x";
+    x86_64-linux = "18f2g9rspfrdwkyj9sj6qlscs0bxwpx8f10fvhfcfcmg5x20hmah";
+    x86_64-darwin = "1364hjymbb9nkbb6bwb55s4s5vhs94c35w3ydfbjbsr0wklyc0wf";
   }.${system};
 in
   callPackage ./generic.nix rec {
@@ -21,7 +21,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.49.1";
+    version = "1.49.2";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
