From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.53.0 -> 1.53.1
Date: Wed, 10 Feb 2021 00:18:47 +0000
Message-ID: <112602.patch.99526ee8fdf0@nixpkgs.nixlore.dev>
In-Reply-To: <112602@nixpkgs.nixlore.dev>
References: <112602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112602/commits/99526ee8fdf0d4ca726a18df44c4ffc3e75e0ed0
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 3cddd8273736..b0e9c74436d8 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "07wbh4sfvnmvif1a03z8bbqrjmcwmb4q5nn3l2r738i9wrxdxjja";
-    x86_64-darwin = "0djcx4n17giynckhsqqx8q7j25cxd3xqgjz3jhh8xh54h4fbvmbz";
-    aarch64-linux = "172x6c2pl994ps4xbrgrkzdb02gmpqag61sbxc7796cx0xk8bjpi";
-    armv7l-linux = "008bf7iwfizbn67wl1cxahl6h7pg04ms4q2nmr0dndcpxgc1q5gd";
+    x86_64-linux = "00viilfynfr3zha6vpx2r888irq287k8bhdabvr3nyz4gbaix80w";
+    x86_64-darwin = "1cicn5yk4rnypjq6hbx43biz3cgnij7livyqwbjx60vi1dv3xqnc";
+    aarch64-linux = "0pzlgdvbc0nipb942jnr3sgkg9d53ll0xv6issxhlrhf7p3jxd84";
+    armv7l-linux = "07hjgydabgannpv6rhzlgb74i60j95im8vn3fi203zhjng01di0m";
   }.${system};
 in
   callPackage ./generic.nix rec {
@@ -25,7 +25,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.53.0";
+    version = "1.53.1";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
