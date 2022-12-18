From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ldapdomaindump: 0.9.3 -> 0.9.4
Date: Sun, 18 Dec 2022 19:38:14 +0000
Message-ID: <206741.patch.f47b9e01d9ea@nixpkgs.nixlore.dev>
In-Reply-To: <206741@nixpkgs.nixlore.dev>
References: <206741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206741/commits/f47b9e01d9eac92c5919a4b5b5e4534f2146aa99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldapdomaindump/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldapdomaindump/default.nix b/pkgs/development/python-modules/ldapdomaindump/default.nix
index 3e1358cd8f22..c19ce7010c51 100644
--- a/pkgs/development/python-modules/ldapdomaindump/default.nix
+++ b/pkgs/development/python-modules/ldapdomaindump/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "ldapdomaindump";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "10cis8cllpa9qi5qil9k7521ag3921mxwg2wj9nyn0lk41rkjagc";
+    sha256 = "sha256-mdzaFwUKllSZZuU7yJ5x2mcAlNU9lUKzsNAZfQNeb1I=";
   };
 
   propagatedBuildInputs = [ dnspython future ldap3 ];
