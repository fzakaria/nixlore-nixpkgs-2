From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.holidays: 0.31 -> 0.32
Date: Tue, 22 Aug 2023 07:08:45 +0000
Message-ID: <250693.patch.f73cc9ad6f0d@nixpkgs.nixlore.dev>
In-Reply-To: <250693@nixpkgs.nixlore.dev>
References: <250693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250693/commits/f73cc9ad6f0d6a10c168988fb638b5b46629a89e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 72ceaad78ec96..4af0fa0c3dc12 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.31";
+  version = "0.32";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
