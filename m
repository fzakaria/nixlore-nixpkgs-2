From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/vyper/default.nix
Date: Tue, 24 Nov 2020 10:34:15 +0000
Message-ID: <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
In-Reply-To: <104758@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758/commits/86df2a78a34d4786c30f1bf439e2210094d02bc0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/vyper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index f2637c63d011..3a584ab20181 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -33,10 +33,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     asttokens
     pycryptodome
-    pytest_xdist
-    pytestcov
-    recommonmark
     semantic-version
+
+    # docs
+    recommonmark
     sphinx
     sphinx_rtd_theme
   ];
