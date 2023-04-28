From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bashlex: 0.16 -> 0.18
Date: Fri, 28 Apr 2023 08:26:37 +0000
Message-ID: <228675.patch.60a6ce7a501b@nixpkgs.nixlore.dev>
In-Reply-To: <228675@nixpkgs.nixlore.dev>
References: <228675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228675/commits/60a6ce7a501b81fe22bd63fe133db2a6f6bd2324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/idank/bashlex/compare/0.16...0.18
---
 pkgs/development/python-modules/bashlex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bashlex/default.nix b/pkgs/development/python-modules/bashlex/default.nix
index e1d635c18b69..7f97f5d933cb 100644
--- a/pkgs/development/python-modules/bashlex/default.nix
+++ b/pkgs/development/python-modules/bashlex/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "bashlex";
-  version = "0.16";
+  version = "0.18";
 
   format = "setuptools";
 
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "idank";
     repo = pname;
     rev = version;
-    hash = "sha256-vpcru/ax872WK3XuRQWTmTD9zRdObn2Bit6kY9ZIQaI=";
+    hash = "sha256-ddZN91H95RiTLXx4lpES1Dmz7nNsSVUeuFuOEpJ7LQI=";
   };
 
   # workaround https://github.com/idank/bashlex/issues/51
