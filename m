From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiohttp-sock: add mbalatsko as maintainer
Date: Wed, 04 Oct 2023 14:30:19 +0000
Message-ID: <259006.patch.0f857f9932a4@nixpkgs.nixlore.dev>
In-Reply-To: <259006@nixpkgs.nixlore.dev>
References: <259006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259006/commits/0f857f9932a4d56de2bee119b3fe1d4b21cbd411
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-socks/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-socks/default.nix b/pkgs/development/python-modules/aiohttp-socks/default.nix
index f04c2b477e0a..4266c6eeb658 100644
--- a/pkgs/development/python-modules/aiohttp-socks/default.nix
+++ b/pkgs/development/python-modules/aiohttp-socks/default.nix
@@ -39,9 +39,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiohttp_socks" ];
 
-  meta = {
+  meta = with lib; {
     description = "SOCKS proxy connector for aiohttp";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
     homepage = "https://github.com/romis2012/aiohttp-socks";
+    maintainers = with maintainers; [ mbalatsko ];
   };
 }
