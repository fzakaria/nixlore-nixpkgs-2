From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-gitlab: update supported Python releases
Date: Thu, 06 Jan 2022 05:07:03 +0000
Message-ID: <153680.patch.ec3c2e3776dd@nixpkgs.nixlore.dev>
In-Reply-To: <153680@nixpkgs.nixlore.dev>
References: <153680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153680/commits/ec3c2e3776dd7e2904950cb77684fd4279f4ac0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-gitlab/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-gitlab/default.nix b/pkgs/development/python-modules/python-gitlab/default.nix
index da244944628c..c3e35db28aa1 100644
--- a/pkgs/development/python-modules/python-gitlab/default.nix
+++ b/pkgs/development/python-modules/python-gitlab/default.nix
@@ -11,7 +11,9 @@
 buildPythonPackage rec {
   pname = "python-gitlab";
   version = "3.0.0";
-  disabled = pythonOlder "3.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
