From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.safety: fix typo
Date: Mon, 06 Jun 2022 19:14:04 +0000
Message-ID: <176607.patch.1f36879ade41@nixpkgs.nixlore.dev>
In-Reply-To: <176607@nixpkgs.nixlore.dev>
References: <176607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176607/commits/1f36879ade41d939d6af2d3a05e5977b020be946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safety/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
index 49603322a8fc..60c23e3c6a2b 100644
--- a/pkgs/development/python-modules/safety/default.nix
+++ b/pkgs/development/python-modules/safety/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pname = "safety";
   version = "1.10.3";
 
-  diabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.5";
 
   format = "setuptools";
 
