From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.Nikola: Disable Python older 3.7
Date: Tue, 02 Aug 2022 20:45:50 +0000
Message-ID: <184890.patch.36b8fc61cd46@nixpkgs.nixlore.dev>
In-Reply-To: <184890@nixpkgs.nixlore.dev>
References: <184890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184890/commits/36b8fc61cd46cdea082d0ed5d6da8cb115316e9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Nikola/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/Nikola/default.nix b/pkgs/development/python-modules/Nikola/default.nix
index 804a93883b7a..83d2fb638859 100644
--- a/pkgs/development/python-modules/Nikola/default.nix
+++ b/pkgs/development/python-modules/Nikola/default.nix
@@ -42,7 +42,7 @@
 buildPythonPackage rec {
   pname = "Nikola";
   version = "8.2.3";
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
