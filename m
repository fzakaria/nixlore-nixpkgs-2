From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.53.2 -> 1.54.1
Date: Sat, 06 Mar 2021 12:12:41 +0000
Message-ID: <115249.patch.795a77650f2c@nixpkgs.nixlore.dev>
In-Reply-To: <115249@nixpkgs.nixlore.dev>
References: <115249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115249/commits/795a77650f2c96d51e9edba5c1fa643f4a1689d5
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index e772796c34eb..f230ff1568c5 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0c0m5qkqv3zhcxmwx72b7z67sjcd1miv8d10kxpk9vffyrxkmj93";
-    x86_64-darwin = "1spd5rbhra4n38lp0sgxd2cr1bngsmi32a43g02vdmmhkmk0iixc";
-    aarch64-linux = "1ql3hn6c59g7d0cwhg54ixww2i9jmkjw3nyzz97yw8wk63zwz024";
-    armv7l-linux = "0pdqcbw7rygvdzys787kf8ag17g9qyv7k33dqhi5h2zc96j867c0";
+    x86_64-linux = "04rw3r119kfmyhmyn4zd9nxq82limji8c7yhvscsh8ffsl2nd1z1";
+    x86_64-darwin = "13msq0ryzw8piddni2kb5kis5a1mnhq0hhgn3ykffcwr05dzfp4z";
+    aarch64-linux = "0yb0gfrdb2qfjnk5p62yb124rw34xxgcix6r3yqrnaxcip3w7iiz";
+    armv7l-linux = "18z9dknlhhk29gmyxvsqwh8m2ipiad23f05zcblxx4fmniir0ip7";
   }.${system};
 in
   callPackage ./generic.nix rec {
@@ -25,7 +25,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.53.2";
+    version = "1.54.1";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
