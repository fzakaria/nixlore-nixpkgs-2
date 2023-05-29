From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bx-py-utils: add changelog to meta
Date: Mon, 29 May 2023 20:23:32 +0000
Message-ID: <234867.patch.30b3ed81de11@nixpkgs.nixlore.dev>
In-Reply-To: <234867@nixpkgs.nixlore.dev>
References: <234867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234867/commits/30b3ed81de11c248e60191482125a1572e38d0b1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 172ec1bfa10b6968b8b46a820a07717d9b440368)
---
 pkgs/development/python-modules/bx-py-utils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bx-py-utils/default.nix b/pkgs/development/python-modules/bx-py-utils/default.nix
index a9ec9780be16..6dd705585f3d 100644
--- a/pkgs/development/python-modules/bx-py-utils/default.nix
+++ b/pkgs/development/python-modules/bx-py-utils/default.nix
@@ -82,6 +82,7 @@ buildPythonPackage rec {
   meta = {
     description = "Various Python utility functions";
     homepage = "https://github.com/boxine/bx_py_utils";
+    changelog = "https://github.com/boxine/bx_py_utils/releases/tag/${src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
