From: "Paho Lurie-Gregg" <paho@paholg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: tvnamer: 2.5.1 -> 3.0
Date: Sun, 16 Aug 2020 22:49:36 +0000
Message-ID: <95626.patch.3c5db3589781@nixpkgs.nixlore.dev>
In-Reply-To: <95626@nixpkgs.nixlore.dev>
References: <95626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95626/commits/3c5db3589781023e6be5c5d8d65e2c275aed0ba3
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tvnamer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tvnamer/default.nix b/pkgs/development/python-modules/tvnamer/default.nix
index 29db9a702b03..dc5259017753 100644
--- a/pkgs/development/python-modules/tvnamer/default.nix
+++ b/pkgs/development/python-modules/tvnamer/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "tvnamer";
-  version = "2.5.1";
+  version = "3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ba181a947dcfe20c860825b3580d2a6f1a896cf9b5fef093b8c3f00640581a1f";
+    sha256 = "0szg3k9zcnba7a8fw1fz3hr72lwlysfbm7hkabkaik69vra77bh0";
   };
 
   checkInputs = [ pytest ];
