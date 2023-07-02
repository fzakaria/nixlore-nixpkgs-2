From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Tobias_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mautrix: 0.19.16 -> 0.20.0
Date: Sun, 02 Jul 2023 15:56:59 +0000
Message-ID: <241134.patch.4df93f374d83@nixpkgs.nixlore.dev>
In-Reply-To: <241134@nixpkgs.nixlore.dev>
References: <241134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241134/commits/4df93f374d8372bd1af11a8967e8ac20c4a3b99b
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mautrix/python/compare/v0.19.16...v0.20.0

Changelog: https://github.com/mautrix/python/releases/tag/v0.20.0
---
 pkgs/development/python-modules/mautrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index b97730fbd4d1..74a44ad69287 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.19.16";
+  version = "0.20.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "mautrix";
     repo = "python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aZlc4+J5Q+N9qEzGUMhsYguPdUy+E5I06wrjVyqvVDk=";
+    hash = "sha256-op28CGpJBcCBiy0WXboaf4JeNRIMX6653QkAV6XW/yI=";
   };
 
   propagatedBuildInputs = [
