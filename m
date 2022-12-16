From: "Iztok Fister Jr" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Fri, 16 Dec 2022 13:16:56 +0000
Message-ID: <206400.patch.149cbebf93cb@nixpkgs.nixlore.dev>
In-Reply-To: <206400@nixpkgs.nixlore.dev>
References: <206400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206400/commits/149cbebf93cbf000f1689e44cdc3a1e24e6f5575
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nianet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
index d57868c14f1a..4adca2e5b701 100644
--- a/pkgs/development/python-modules/nianet/default.nix
+++ b/pkgs/development/python-modules/nianet/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "NiaNet";
+  pname = "nianet";
   version = "1.1.4";
   format = "pyproject";
 
