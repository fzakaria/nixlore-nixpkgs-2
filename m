From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] torchdata-bin: 0.3.0 -> 0.4.1
Date: Sun, 21 Aug 2022 18:42:35 +0000
Message-ID: <187779.patch.46fb58dc9eae@nixpkgs.nixlore.dev>
In-Reply-To: <187779@nixpkgs.nixlore.dev>
References: <187779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187779/commits/46fb58dc9eae5e73d4a42b9784bbdd507d44fa8b
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchdata/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchdata/bin.nix b/pkgs/development/python-modules/torchdata/bin.nix
index 1070be97e80d..9e573ff95690 100644
--- a/pkgs/development/python-modules/torchdata/bin.nix
+++ b/pkgs/development/python-modules/torchdata/bin.nix
@@ -33,7 +33,7 @@ let
 in
 buildPythonPackage rec {
   pname = "torchdata";
-  version = "0.3.0";
+  version = "0.4.1";
   format = "wheel";
 
   src =
