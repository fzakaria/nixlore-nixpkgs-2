From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.types-pytz: 2021.3.2 -> 2021.3.3
Date: Tue, 14 Dec 2021 22:47:37 +0000
Message-ID: <150778.patch.4e8eef8744e1@nixpkgs.nixlore.dev>
In-Reply-To: <150778@nixpkgs.nixlore.dev>
References: <150778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150778/commits/4e8eef8744e1d3ebd29e34063d12bd2e458d1ef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index b4c07bbaedbc..e0a89e9aba1f 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "types-pytz";
-  version = "2021.3.2";
+  version = "2021.3.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-xO42Rm+u2a8zTRUJPQXOpBYyPS0EMVi7WCu5TAQav1E=";
+    sha256 = "f6d21d6687935a1615db464b1e1df800d19502c36bc0486f43be7dfd2c404947";
   };
 
   # Modules doesn't have tests
