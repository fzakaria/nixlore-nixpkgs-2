From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msoffcrypto-tool: 6.1.0 -> 6.1.1
Date: Sun, 13 Dec 2026 00:59:31 +0000
Message-ID: <601621.patch.3549ed62b64f@nixpkgs.nixlore.dev>
In-Reply-To: <601621@nixpkgs.nixlore.dev>
References: <601621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601621/commits/3549ed62b64f8ab1b69a170e04dc6af4d15d47f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msoffcrypto-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msoffcrypto-tool/default.nix b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
index 6bace9d5e2e1..0bf1b161b715 100644
--- a/pkgs/development/python-modules/msoffcrypto-tool/default.nix
+++ b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msoffcrypto-tool";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolze";
     repo = "msoffcrypto-tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cMFtmSeozq6fQTkFY0e4N9zPzZcVecMaQWb1naLFj1A=";
+    hash = "sha256-CUU52H/B1ZeZXiUNjXZxuLVEdYAa+H0OhwRQmk8IeHQ=";
   };
 
   build-system = [ poetry-core ];
