From: "Claas Augner" <nixos@caugner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.phpstorm: 2021.1 -> 2021.1.1
Date: Wed, 21 Apr 2021 13:38:30 +0000
Message-ID: <120063.patch.4b949f94b079@nixpkgs.nixlore.dev>
In-Reply-To: <120063@nixpkgs.nixlore.dev>
References: <120063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120063/commits/4b949f94b079e69abb38af378ddeb9eec1400fb2
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 1da4a24b3eae..62bdc1f9b4c4 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -321,12 +321,12 @@ in
 
   phpstorm = buildPhpStorm rec {
     name = "phpstorm-${version}";
-    version = "2021.1"; /* updated by script */
+    version = "2021.1.1"; /* updated by script */
     description = "Professional IDE for Web and PHP developers";
     license = lib.licenses.unfree;
     src = fetchurl {
       url = "https://download.jetbrains.com/webide/PhpStorm-${version}.tar.gz";
-      sha256 = "052m7mqa1s548my0gda9y2mysi2ijq27c9b3bskrwqsf1pm5ry63"; /* updated by script */
+      sha256 = "1dl5151a15g4mwyrbnxds42zk577hyyl12x5qgcxkhp01iwjq0ic"; /* updated by script */
     };
     wmClass = "jetbrains-phpstorm";
     update-channel = "PhpStorm RELEASE";
