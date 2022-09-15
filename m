From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.71.0.22245 -> 1.71.1.22256
Date: Thu, 15 Sep 2022 01:21:36 +0000
Message-ID: <191256.patch.aa453c0e1dff@nixpkgs.nixlore.dev>
In-Reply-To: <191256@nixpkgs.nixlore.dev>
References: <191256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191256/commits/aa453c0e1dffd0051b62ece47b0b18bb38e464a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index a739fc5c4a8f..f4bd445d3d9c 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -15,11 +15,11 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "03lbfl3azrjhxzkadrz632dpwnv6hyyls10mc8wzspwraz77v1m5";
-    x86_64-darwin = "1fd66fbs414lja7ca38sdgx02nw9w1qfrlxhcb52ijls5xbmbgm4";
-    aarch64-linux = "0hwzx0lvrxrzrpggpsymjzy53dq4msg0j3vrxq82308ydc5ssnzd";
-    aarch64-darwin = "0dqhi6br29bq8a97wgfxgz4d236cg0ydgaqv8j5nqjgvjwp13p9l";
-    armv7l-linux = "07qq0ic9nckl9fkk5rl9dy4gksw3l248jsy7v8ws8f3mq4l8gi49";
+    x86_64-linux = "0kyzd100j5hvzmk6qjc57npaq43hf2n3j6s1drvl1xr4q40p7y0s";
+    x86_64-darwin = "1dsf6fbsd26dq57gd92qgpr76kj98zicnasfbzvkdj0gyc5as5pm";
+    aarch64-linux = "0j3s2kajmlfdv465r09hzkrxdvrzrdlfbcj9g8w6nicay5fql0r2";
+    aarch64-darwin = "1fpi83lvrbyzhayr95kn4hncvxbhk0ma4yvl5rvximd4pw7hn13k";
+    armv7l-linux = "02vfp33c70by2xig9baa8xdyb1b5pfjzw0gin3yndccp2a36mfmw";
   }.${system} or throwSystem;
 
   sourceRoot = if stdenv.isDarwin then "" else ".";
@@ -29,7 +29,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.71.0.22245";
+    version = "1.71.1.22256";
     pname = "vscodium";
 
     executableName = "codium";
