From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.rzpipe: add changelog to meta
Date: Wed, 09 Aug 2023 18:54:06 +0000
Message-ID: <248173.patch.9ebbac3799c9@nixpkgs.nixlore.dev>
In-Reply-To: <248173@nixpkgs.nixlore.dev>
References: <248173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248173/commits/9ebbac3799c9854ed1bf526ad2196b095b39d864
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rzpipe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/rzpipe/default.nix b/pkgs/development/python-modules/rzpipe/default.nix
index 9266a1dec7fc..4960c7894030 100644
--- a/pkgs/development/python-modules/rzpipe/default.nix
+++ b/pkgs/development/python-modules/rzpipe/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python interface for rizin";
     homepage = "https://rizin.re";
+    changelog = "https://github.com/rizinorg/rizin/releases/tag/v0.6.0";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
