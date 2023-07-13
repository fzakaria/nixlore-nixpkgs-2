From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.speechbrain: correct format
Date: Thu, 13 Jul 2023 15:07:23 +0000
Message-ID: <243290.patch.435f37a824d0@nixpkgs.nixlore.dev>
In-Reply-To: <243290@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290/commits/435f37a824d0c31a0f1276fb4387b0a77e205981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/speechbrain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
index b252e1b6ab22..e0a72e331f06 100644
--- a/pkgs/development/python-modules/speechbrain/default.nix
+++ b/pkgs/development/python-modules/speechbrain/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "speechbrain";
   version = "0.5.14";
-  format = "pyproject";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
