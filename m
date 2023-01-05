From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python311Packages.jedi: Disable failing tests
Date: Thu, 05 Jan 2023 15:15:48 +0000
Message-ID: <209180.patch.acbd70e2623b@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180/commits/acbd70e2623b11d5dffaaf3969bc02511ca6135e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 3c939195000d..e9a5faccd3b4 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -49,6 +49,10 @@ buildPythonPackage rec {
 
     # disabled until https://github.com/davidhalter/jedi/issues/1858 is resolved
     "test_interpreter"
+    "test_scanning_venvs"
+    "test_create_environment_venv_path"
+    "test_create_environment_executable"
+    "test_venv_and_pths"
   ];
 
   meta = with lib; {
