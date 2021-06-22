From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/pyvis/default.nix
Date: Tue, 22 Jun 2021 16:49:42 +0000
Message-ID: <127811.patch.d544b7bc8692@nixpkgs.nixlore.dev>
In-Reply-To: <127811@nixpkgs.nixlore.dev>
References: <127811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127811/commits/d544b7bc8692c075ed52ea2a5ca0475d49982f6e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvis/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvis/default.nix b/pkgs/development/python-modules/pyvis/default.nix
index c9b45d95a45c..a0a024c56ca7 100644
--- a/pkgs/development/python-modules/pyvis/default.nix
+++ b/pkgs/development/python-modules/pyvis/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   pname = "pyvis";
   version = "unstable-2021-04-29";
 
-  disabled = !isPy3k;
-
   # We use unstable, as test are failing for 0.1.9
   src = fetchFromGitHub {
     owner = "WestHealth";
