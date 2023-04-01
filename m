From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.holidays: 0.21 -> 0.21.13
Date: Sat, 01 Apr 2023 21:58:33 +0000
Message-ID: <224281.patch.c819f0adc75e@nixpkgs.nixlore.dev>
In-Reply-To: <224281@nixpkgs.nixlore.dev>
References: <224281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224281/commits/c819f0adc75eccb71d95df4bd7c23c06471ccf43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dr-prodigy/python-holidays/blob/v.0.21.13/CHANGES
---
 pkgs/development/python-modules/holidays/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 0110d038e64b..714a91e177cc 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.21";
+  version = "0.21.13";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -46,3 +46,4 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ jluttine ];
   };
 }
+
