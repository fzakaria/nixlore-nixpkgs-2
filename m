From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.docformatter: update disabled
Date: Sun, 23 Apr 2023 03:55:10 +0000
Message-ID: <227737.patch.5ea90577ffed@nixpkgs.nixlore.dev>
In-Reply-To: <227737@nixpkgs.nixlore.dev>
References: <227737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227737/commits/5ea90577ffedaa09a52b4979565f3850592ebe91
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docformatter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docformatter/default.nix b/pkgs/development/python-modules/docformatter/default.nix
index cc3fecb63ee7..11958148d879 100644
--- a/pkgs/development/python-modules/docformatter/default.nix
+++ b/pkgs/development/python-modules/docformatter/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pname = "docformatter";
   version = "1.6.2";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   format = "pyproject";
 
