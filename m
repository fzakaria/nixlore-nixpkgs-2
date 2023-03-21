From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.torchinfo: fix pythonImportsCheck
Date: Tue, 21 Mar 2023 01:29:57 +0000
Message-ID: <222273.patch.9b5fb1838d85@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273/commits/9b5fb1838d85f74a4c7f5b2362cec1570ba682e3
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchinfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchinfo/default.nix b/pkgs/development/python-modules/torchinfo/default.nix
index 67945d9bd2f2..420a5fd8dfc5 100644
--- a/pkgs/development/python-modules/torchinfo/default.nix
+++ b/pkgs/development/python-modules/torchinfo/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [
-    "torchvision"
+    "torchinfo"
   ];
 
   meta = with lib; {
