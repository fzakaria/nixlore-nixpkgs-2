From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/tools/selenium/chromedriver/default.nix
Date: Tue, 28 Sep 2021 08:51:32 +0000
Message-ID: <139723.patch.852612eac99d@nixpkgs.nixlore.dev>
In-Reply-To: <139723@nixpkgs.nixlore.dev>
References: <139723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139723/commits/852612eac99dc403c0ea09a5daca9b65b5b7e123
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/selenium/chromedriver/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
index 2371c2032dee..4df279f73133 100644
--- a/pkgs/development/tools/selenium/chromedriver/default.nix
+++ b/pkgs/development/tools/selenium/chromedriver/default.nix
@@ -51,8 +51,7 @@ in stdenv.mkDerivation rec {
     wrapProgram "$out/bin/chromedriver" --prefix LD_LIBRARY_PATH : "${libs}"
   '';
 
-  passthru.tests.version =
-    testVersion { package = chromedriver; };
+  passthru.tests.version = testVersion { package = chromedriver; };
 
   meta = with lib; {
     homepage = "https://chromedriver.chromium.org/";
