From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.55.0 -> 1.55.1
Date: Sat, 10 Apr 2021 12:10:38 +0000
Message-ID: <119024.patch.73fa226856b9@nixpkgs.nixlore.dev>
In-Reply-To: <119024@nixpkgs.nixlore.dev>
References: <119024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119024/commits/73fa226856b9dfff702d40cbcd30b4179c332534
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 09a58e7dfd1a..62b3f5fe9f51 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0z1diiiykv4ilsiljffz9sl2mlvrxq0xwm8ga2ralfvjwbhzr6dn";
-    x86_64-darwin = "02gzw46w3kzw1ya9nx8fkhvzi0mbpz2fyp47n58jki2zkdsfiwzh";
-    aarch64-linux = "0bkvgdxch95dqcb41ncsjkaaswmwv6zad4hzdsr3famjm2vym1ky";
-    armv7l-linux = "0wdp97ihdnx9bcyn2dh6wzhb7qvdj6x730r7ng1q3i9jhd19wfi3";
+    x86_64-linux = "18fb17m3c3688anczkagb658r8bi48i9yv7limy7xrdlfvdgx2xa";
+    x86_64-darwin = "0260a54xlkinpw6qphbrpl70v6h89nlq7smvifympiy973gdz9iy";
+    aarch64-linux = "0czchpsb2cz1cbma9i8bwyb3c02sl3qas8v1bxmyr9fg3y0wva60";
+    armv7l-linux = "1gd37kn9yzl0cdkkz9cpxm6igpj8405m4gib8ynl7sw8cg8iav6l";
   }.${system};
 in
   callPackage ./generic.nix rec {
@@ -25,7 +25,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.55.0";
+    version = "1.55.1";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
