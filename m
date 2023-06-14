From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] felix-fm: fix build
Date: Wed, 14 Jun 2023 23:33:37 +0000
Message-ID: <237849.patch.bd5583e3e017@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/bd5583e3e0170ac324d3d1835a4bee35a249514e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/felix-fm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/file-managers/felix-fm/default.nix b/pkgs/applications/file-managers/felix-fm/default.nix
index bdaa7abe04b7..3d6426edcedd 100644
--- a/pkgs/applications/file-managers/felix-fm/default.nix
+++ b/pkgs/applications/file-managers/felix-fm/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , pkg-config
 , bzip2
+, oniguruma
 , zstd
 , zoxide
 }:
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     bzip2
+    oniguruma
     zstd
   ];
 
