From: "dgliwka" <dawid.gliwka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/development/python-modules/hypercorn/default.nix
Date: Wed, 19 May 2021 15:50:37 +0000
Message-ID: <123697.patch.74ffe4030940@nixpkgs.nixlore.dev>
In-Reply-To: <123697@nixpkgs.nixlore.dev>
References: <123697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123697/commits/74ffe40309407907b62bea4fccb33f2ee0c0f07c
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/hypercorn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
index e48ea11c77dd..2eafe31da29c 100644
--- a/pkgs/development/python-modules/hypercorn/default.nix
+++ b/pkgs/development/python-modules/hypercorn/default.nix
@@ -14,7 +14,7 @@
 buildPythonPackage rec {
   pname = "Hypercorn";
   version = "0.11.2";
-  disabled = isPy27 || isPy35 || isPy36;
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitLab {
     owner = "pgjones";
