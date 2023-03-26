From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pytest-testinfra: fix formatting
Date: Sun, 26 Mar 2023 19:57:11 +0000
Message-ID: <223291.patch.7bff033522e9@nixpkgs.nixlore.dev>
In-Reply-To: <223291@nixpkgs.nixlore.dev>
References: <223291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223291/commits/7bff033522e984ba42b4823cac43c35cf152def6
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-testinfra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-testinfra/default.nix b/pkgs/development/python-modules/pytest-testinfra/default.nix
index d18e7bda5496..c4fbeb466b1f 100644
--- a/pkgs/development/python-modules/pytest-testinfra/default.nix
+++ b/pkgs/development/python-modules/pytest-testinfra/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     \ttestinfra_hosts(host_selector): mark test to run on selected hosts \
     \tdestructive: mark test as destructive \
     \tskip_wsl: skip test on WSL, no systemd support' setup.cfg
-    '';
+  '';
 
   # docker is required for all disabled tests
   disabledTests = [
