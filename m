From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pure-cdb: 3.1.1 -> 4.0.0
Date: Thu, 08 Sep 2022 14:10:37 +0000
Message-ID: <190344.patch.f5cd270e2c81@nixpkgs.nixlore.dev>
In-Reply-To: <190344@nixpkgs.nixlore.dev>
References: <190344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190344/commits/f5cd270e2c8116816b3bef8536ca926b1e7fb289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pure-cdb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pure-cdb/default.nix b/pkgs/development/python-modules/pure-cdb/default.nix
index 29905d72cf27..2683499dce2c 100644
--- a/pkgs/development/python-modules/pure-cdb/default.nix
+++ b/pkgs/development/python-modules/pure-cdb/default.nix
@@ -2,15 +2,15 @@
 
 buildPythonPackage rec {
   pname = "pure-cdb";
-  version = "3.1.1";
+  version = "4.0.0";
   disabled = pythonOlder "3.4";
 
   # Archive on pypi has no tests.
   src = fetchFromGitHub {
     owner = "bbayles";
     repo = "python-pure-cdb";
-    rev = "v${version}";
-    hash = "sha256-/FAe4NkY5unt83BOnJ3QqBJFQCPdQnbMVl1fSZ511Fc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-7zxQO+oTZJhXfM2yijGXchLixiQRuFTOSESVlEc+T0s=";
   };
 
   checkInputs = [ flake8 ];
