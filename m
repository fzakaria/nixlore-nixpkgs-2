From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.botocore: add format = "setuptools"
Date: Sat, 22 Jul 2023 18:30:46 +0000
Message-ID: <244878.patch.020bfb11e008@nixpkgs.nixlore.dev>
In-Reply-To: <244878@nixpkgs.nixlore.dev>
References: <244878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244878/commits/020bfb11e00824bee77f2cf1c2a0ae481133038a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 303074c1b3ef..1693f2258bcc 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -11,6 +11,7 @@
 buildPythonPackage rec {
   pname = "botocore";
   version = "1.31.9"; # N.B: if you change this, change boto3 and awscli to a matching version
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
