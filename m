From: "Max Bachmann" <kontakt@maxbachmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove jarowinkler from propagatedBuildInputs
Date: Sat, 03 Dec 2022 10:53:39 +0000
Message-ID: <204259.patch.821ca1301fa3@nixpkgs.nixlore.dev>
In-Reply-To: <204259@nixpkgs.nixlore.dev>
References: <204259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204259/commits/821ca1301fa36886c0172799787276b346ea390d
X-GitHub-Login: maxbachmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 07b7f89b2e16..5b61fcb1cc31 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -50,7 +50,6 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    jarowinkler
     numpy
   ];
 
