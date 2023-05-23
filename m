From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/takethetime/default.nix
Date: Tue, 23 May 2023 23:15:59 +0000
Message-ID: <233694.patch.6e4c540eeb44@nixpkgs.nixlore.dev>
In-Reply-To: <233694@nixpkgs.nixlore.dev>
References: <233694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233694/commits/6e4c540eeb449120720c60ad60365eb7a5c214f4
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/takethetime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/takethetime/default.nix b/pkgs/development/python-modules/takethetime/default.nix
index 66a9373a6cde..7bc914ed85db 100644
--- a/pkgs/development/python-modules/takethetime/default.nix
+++ b/pkgs/development/python-modules/takethetime/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.6";
 
-  # Tests are timing dependent and aren't included with PyPI distribution
+  # all tests are timing dependent
   doCheck = false;
 
   pythonImportsCheck = [ "takethetime" ];
