From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.treex: does not directly depend on jaxlib
Date: Mon, 14 Feb 2022 03:45:26 +0000
Message-ID: <159933.patch.83175b74683b@nixpkgs.nixlore.dev>
In-Reply-To: <159933@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933/commits/83175b74683bfd965705002b9fe96d23e1e6b3cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treex/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/treex/default.nix b/pkgs/development/python-modules/treex/default.nix
index 7ed83adc64d1..ba9c7cccd1f8 100644
--- a/pkgs/development/python-modules/treex/default.nix
+++ b/pkgs/development/python-modules/treex/default.nix
@@ -39,8 +39,6 @@ buildPythonPackage rec {
     poetry-core
   ];
 
-  buildInputs = [ jaxlib ];
-
   propagatedBuildInputs = [
     einops
     flax
