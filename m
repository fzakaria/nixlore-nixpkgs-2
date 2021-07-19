From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/pylsp-mypy/default.nix
Date: Mon, 19 Jul 2021 15:09:14 +0000
Message-ID: <130642.patch.979fadf858cb@nixpkgs.nixlore.dev>
In-Reply-To: <130642@nixpkgs.nixlore.dev>
References: <130642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130642/commits/979fadf858cbcb564f69a9d368a19e8d8ecbe399
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/pylsp-mypy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
index eb9747325a0f..c800e1f6de91 100644
--- a/pkgs/development/python-modules/pylsp-mypy/default.nix
+++ b/pkgs/development/python-modules/pylsp-mypy/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "pylsp-mypy";
   version = "0.5.1";
-  disabled = !(pythonAtLeast "3.6");
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "Richardk2n";
