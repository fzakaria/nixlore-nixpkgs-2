From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.brother: update stale substituteInPlace
Date: Sat, 28 May 2022 12:59:32 +0000
Message-ID: <175123.patch.6c65b37d3ebe@nixpkgs.nixlore.dev>
In-Reply-To: <175123@nixpkgs.nixlore.dev>
References: <175123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175123/commits/6c65b37d3ebe3a9b42adacfc078d04a421e7b13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brother/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
index f0b800d6d1e5..45889d3f1594 100644
--- a/pkgs/development/python-modules/brother/default.nix
+++ b/pkgs/development/python-modules/brother/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace '"pytest-runner"' ""
     substituteInPlace requirements.txt \
-      --replace "pysnmplib==5.0.10" "pysnmplib>=5.0.10"
+      --replace "pysnmplib==" "pysnmplib>="
   '';
 
   pythonImportsCheck = [
