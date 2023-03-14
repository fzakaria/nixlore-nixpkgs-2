From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python310Packages.aioxmpp: Propgate pytz
Date: Tue, 14 Mar 2023 18:39:30 +0000
Message-ID: <221200.patch.abec5321241a@nixpkgs.nixlore.dev>
In-Reply-To: <221200@nixpkgs.nixlore.dev>
References: <221200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221200/commits/abec5321241a405806c4ed852f3b664a650482de
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing undeclared dependency.
---
 pkgs/development/python-modules/aioxmpp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioxmpp/default.nix b/pkgs/development/python-modules/aioxmpp/default.nix
index 133d9ffc7268..edc9b8def3da 100644
--- a/pkgs/development/python-modules/aioxmpp/default.nix
+++ b/pkgs/development/python-modules/aioxmpp/default.nix
@@ -10,6 +10,7 @@
 , pyasn1
 , pyasn1-modules
 , pyopenssl
+, pytz
 , sortedcollections
 , tzlocal
 , pytestCheckHook
@@ -38,6 +39,7 @@ buildPythonPackage rec {
     pyasn1
     pyasn1-modules
     pyopenssl
+    pytz
     sortedcollections
     tzlocal
   ];
