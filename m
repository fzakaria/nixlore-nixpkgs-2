From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.nbxmpp: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:19 +0000
Message-ID: <257527.patch.bbaf9a66b6e6@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/bbaf9a66b6e67bbeb9383de969ccda01a8b6cf57
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index 7ad403678cef..5be2f2a773cd 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     packaging
     pygobject3
     pyopenssl
+    packaging
+    setuptools
   ];
 
   nativeCheckInputs = [
