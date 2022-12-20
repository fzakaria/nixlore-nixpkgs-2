From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yutto: 2.0.0b16 -> 2.0.0b17
Date: Tue, 20 Dec 2022 10:35:45 +0000
Message-ID: <206987.patch.bba2e330b01c@nixpkgs.nixlore.dev>
In-Reply-To: <206987@nixpkgs.nixlore.dev>
References: <206987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206987/commits/bba2e330b01c44fde4fe2f0e0b4ba9e174cba59c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yutto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/yutto/default.nix b/pkgs/tools/misc/yutto/default.nix
index 3452277c1fe5..11db07c34635 100644
--- a/pkgs/tools/misc/yutto/default.nix
+++ b/pkgs/tools/misc/yutto/default.nix
@@ -9,14 +9,14 @@ with python3.pkgs;
 
 buildPythonApplication rec {
   pname = "yutto";
-  version = "2.0.0b16";
+  version = "2.0.0b17";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aGmayZGXmEyVuUKDKrgcYuPKsib/c5ou5CZ+Sag6Evk=";
+    hash = "sha256-gtpB/VWBTfC1WsoK+Gdojt6LAn3hO7dd5uF6PdKgyK0=";
   };
 
   nativeBuildInputs = [
