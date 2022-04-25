From: "Shaun Smiley" <senorsmile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upgrade ansible collections to 5.6.0
Date: Mon, 25 Apr 2022 22:28:34 +0000
Message-ID: <170341.patch.a516063993ee@nixpkgs.nixlore.dev>
In-Reply-To: <170341@nixpkgs.nixlore.dev>
References: <170341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170341/commits/a516063993ee096548f4ebba6f56f28b59c93578
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index e3601341a0b8..7b00ac9b2c4d 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -23,8 +23,8 @@
 
 let
   ansible-collections = callPackage ./collections.nix {
-    version = "5.5.0";
-    sha256 = "sha256-uKdtc3iJyb/Q5rDyJ23PjYNtpmcGejVXdvNQTXpm1Rg=";
+    version = "5.6.0";
+    sha256 = "sha256-rNMHMUNBVNo3bO7rQW7hVBzfuOo8ZIAjpVo0yz7K+fM=";
   };
 in
 buildPythonPackage rec {
