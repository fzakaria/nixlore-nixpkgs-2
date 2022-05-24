From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.librouteros: 3.2.0 -> 3.2.1
Date: Tue, 24 May 2022 22:00:37 +0000
Message-ID: <174331.patch.465a7f1ef101@nixpkgs.nixlore.dev>
In-Reply-To: <174331@nixpkgs.nixlore.dev>
References: <174331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174331/commits/465a7f1ef101d4241f5416ef9968ec3f4de5d53a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librouteros/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/librouteros/default.nix b/pkgs/development/python-modules/librouteros/default.nix
index 6e9d3ebd5296..6994c8abca4b 100644
--- a/pkgs/development/python-modules/librouteros/default.nix
+++ b/pkgs/development/python-modules/librouteros/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "librouteros";
-  version = "3.2.0";
+  version = "3.2.1";
   format = "setuptools";
 
   disabled = !isPy3k;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "luqasz";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Zo9HCjYe9cCkqXhikAjDQKQXGkrMni3f+9KoqhZskNk=";
+    sha256 = "sha256-VwpZ1RY6Sul7xvWY7ZoOxZ7KgbRmKRwcVdF9e2b3f6Q=";
   };
 
   checkInputs = [
