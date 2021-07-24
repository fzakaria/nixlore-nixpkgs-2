From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hydrus: Add pylzma as dependency
Date: Sat, 24 Jul 2021 03:05:23 +0000
Message-ID: <131298.patch.97be046b0e01@nixpkgs.nixlore.dev>
In-Reply-To: <131298@nixpkgs.nixlore.dev>
References: <131298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131298/commits/97be046b0e014aafca7edf7e3352d7730a66f7a9
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hydrus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
index 37edc37337a8..ea67f8d52316 100644
--- a/pkgs/applications/graphics/hydrus/default.nix
+++ b/pkgs/applications/graphics/hydrus/default.nix
@@ -34,6 +34,7 @@ pythonPackages.buildPythonPackage rec {
     psutil
     pyopenssl
     pyyaml
+    pylzma
     requests
     send2trash
     service-identity
