From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.bless: propagate dbus-next
Date: Thu, 29 Sep 2022 18:59:44 +0000
Message-ID: <193565.patch.777fb86ebd6a@nixpkgs.nixlore.dev>
In-Reply-To: <193565@nixpkgs.nixlore.dev>
References: <193565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193565/commits/777fb86ebd6a9de99e3616140c2d88991cbec708
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bless/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bless/default.nix b/pkgs/development/python-modules/bless/default.nix
index 1bb92c410d8d..e424a78c10f3 100644
--- a/pkgs/development/python-modules/bless/default.nix
+++ b/pkgs/development/python-modules/bless/default.nix
@@ -2,6 +2,7 @@
 , aioconsole
 , bleak
 , buildPythonPackage
+, dbus-next
 , fetchFromGitHub
 , numpy
 , pytestCheckHook
@@ -24,6 +25,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     bleak
+    dbus-next
   ];
 
   checkInputs = [
