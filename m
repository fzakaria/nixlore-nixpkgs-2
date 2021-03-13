From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.53.2 -> 1.54.2
Date: Sat, 13 Mar 2021 12:12:57 +0000
Message-ID: <116182.patch.8a742ec9225e@nixpkgs.nixlore.dev>
In-Reply-To: <116182@nixpkgs.nixlore.dev>
References: <116182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116182/commits/8a742ec9225e385f3996643c31a3bf8d73f4623e
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index bdc5552a64f9..2682ba71c89f 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1b9pzfi034idhi6f3n0sz3fckf95ckf2qx3sgfn9fx2g52r9m9z1";
-    x86_64-darwin = "1983d8hn04xl5vw7p6842cv5x08q7vilqg7nhvy5yg3lj9q2rpp0";
-    aarch64-linux = "09l32abkq110ib4hjd0yv9avr8a2vg5vs7w4jpk0p499gzrysh2l";
-    armv7l-linux = "1s0gbq1fapq2i905c0xxfyh0656qnb7dmg00khlwbplxzd6i6m18";
+    x86_64-linux = "0civj5hijqscdib3x8y38816khrzr8si9xyj3hb4170vl05nzxz4";
+    x86_64-darwin = "1py6y2qm0v00w9bfakzff5zsrhdm54rh0wkz8q7fph45yqmwzpyl";
+    aarch64-linux = "0jgyf5a6l75nirl9l8a56crirkl9dkqyqgvq85kiw3kycmxq3grw";
+    armv7l-linux = "11v0xf2907l1xcf9hznqpfzvfjzrx0j22hp0p6w3n0008qdv6285";
   }.${system};
 
   sourceRoot = {
@@ -33,7 +33,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.53.2";
+    version = "1.54.2";
     pname = "vscodium";
 
     executableName = "codium";
