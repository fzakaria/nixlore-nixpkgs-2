From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Upgrade to pyproject
Date: Sun, 20 Nov 2022 18:37:20 +0000
Message-ID: <202076.patch.a19c5eab67f9@nixpkgs.nixlore.dev>
In-Reply-To: <202076@nixpkgs.nixlore.dev>
References: <202076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202076/commits/a19c5eab67f981ee3b0d1c06590aeb0fc997eaf4
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/executing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
index 956cf6b37c57..0c7cbf276318 100644
--- a/pkgs/development/python-modules/executing/default.nix
+++ b/pkgs/development/python-modules/executing/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "executing";
   version = "1.2.0";
-  format = "setuptools";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "alexmojaki";
