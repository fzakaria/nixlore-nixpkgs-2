From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.telethon: 1.25.1 -> 1.26.1
Date: Tue, 31 Jan 2023 15:11:02 +0000
Message-ID: <213795.patch.225a1cf41efa@nixpkgs.nixlore.dev>
In-Reply-To: <213795@nixpkgs.nixlore.dev>
References: <213795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213795/commits/225a1cf41efaffb8a22aefd0734f772933202dd8
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telethon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index 3c3bbf5756e0..f40809dabf9e 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "telethon";
-  version = "1.25.1";
+  version = "1.26.1";
   format = "pyproject";
   disabled = pythonOlder "3.5";
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "LonamiWebs";
     repo = "Telethon";
     rev = "refs/tags/v${version}";
-    hash = "sha256-xmFoCUqYo600RH72KWG/aM7hKGiTYdCBsbPOFipxIzA=";
+    hash = "sha256-RxnC+PVSnLeCZ1xap6n6CjpeA8Ig6oLGiB0LDxqUmsA=";
   };
 
   patchPhase = ''
