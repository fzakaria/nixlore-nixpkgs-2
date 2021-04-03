From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: Add aarch64 support
Date: Sat, 03 Apr 2021 14:12:54 +0000
Message-ID: <118408.patch.f822651e70d8@nixpkgs.nixlore.dev>
In-Reply-To: <118408@nixpkgs.nixlore.dev>
References: <118408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118408/commits/f822651e70d83a87c38b0f2367086b0d7cdb4b33
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tree-sitter compiles on aarch64
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index ac2ad69fea33..0ce151f65071 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -135,7 +135,5 @@ rustPlatform.buildRustPackage {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ Profpatsch ];
-    # Aarch has test failures with how tree-sitter compiles the generated C files
-    broken = stdenv.isAarch64;
   };
 }
