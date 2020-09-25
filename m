From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.49.1 -> 1.49.2
Date: Fri, 25 Sep 2020 12:07:17 +0000
Message-ID: <98742.patch.889ec4f9562d@nixpkgs.nixlore.dev>
In-Reply-To: <98742@nixpkgs.nixlore.dev>
References: <98742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98742/commits/889ec4f9562dd1d71965404c0f7f7e7e3aea9553
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index d311e644a293..89dfdbcb59f9 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -11,8 +11,8 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "10v13j1zg1bpgmr99vqhs1gwcipvnbkln0w6yphwn9440fw9fyp4";
-    x86_64-darwin = "1mgi2awrqsm11l1yb8rgmfrxvjfn9z3qvp5np76vgbaibq2ihh0k";
+    x86_64-linux = "19vsip84ljz10lxd0drba217xbf6a7ssg59bnq693gm7jp6zl6gf";
+    x86_64-darwin = "0jcy4qa4q1q4naxb5ncx89vnc4hj3gkn5dw47jn9wir683d10mv5";
   }.${system};
 
   sourceRoot = {
@@ -27,7 +27,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.49.1";
+    version = "1.49.2";
     pname = "vscodium";
 
     executableName = "codium";
