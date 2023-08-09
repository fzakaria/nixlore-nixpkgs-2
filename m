From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.rzpipe: adjust changelog entry
Date: Wed, 09 Aug 2023 18:54:08 +0000
Message-ID: <248173.patch.8af49f9fbd60@nixpkgs.nixlore.dev>
In-Reply-To: <248173@nixpkgs.nixlore.dev>
References: <248173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248173/commits/8af49f9fbd6031b9cff0ef4c237ca72e5e73f7f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rzpipe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rzpipe/default.nix b/pkgs/development/python-modules/rzpipe/default.nix
index 3e831ef3e44e..d5a98e0c63bb 100644
--- a/pkgs/development/python-modules/rzpipe/default.nix
+++ b/pkgs/development/python-modules/rzpipe/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python interface for rizin";
     homepage = "https://rizin.re";
-    changelog = "https://github.com/rizinorg/rizin/releases/tag/v0.6.0";
+    changelog = "https://github.com/rizinorg/rizin/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
