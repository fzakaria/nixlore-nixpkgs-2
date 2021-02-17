From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] pythonPackages.wasmer: remove unused input
Date: Wed, 17 Feb 2021 22:15:12 +0000
Message-ID: <113522.patch.0387db5c021c@nixpkgs.nixlore.dev>
In-Reply-To: <113522@nixpkgs.nixlore.dev>
References: <113522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113522/commits/0387db5c021cc05e84937b10d4350e09202691e7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasmer/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
index 62c8a2a06b71..ff4fffc821fb 100644
--- a/pkgs/development/python-modules/wasmer/default.nix
+++ b/pkgs/development/python-modules/wasmer/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , maturin
 , buildPythonPackage
-, isPy38
 , python
 }:
 let
