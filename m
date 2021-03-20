From: "Mihalis Rasoulis" <rassmike@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Format expected arguments.
Date: Sat, 20 Mar 2021 01:08:31 +0000
Message-ID: <117000.patch.62408b28c91a@nixpkgs.nixlore.dev>
In-Reply-To: <117000@nixpkgs.nixlore.dev>
References: <117000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117000/commits/62408b28c91a4cad3d3a1ba344548c2fb2f3da3d
X-GitHub-Login: rassmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/passage/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
index 076251c27fb0..532ebfe67376 100644
--- a/pkgs/tools/security/passage/default.nix
+++ b/pkgs/tools/security/passage/default.nix
@@ -1,4 +1,12 @@
-{ lib, fetchFromSourcehut, rustPlatform, installShellFiles, asciidoctor, python3, xorg, passAlias ? false }:
+{ lib
+, rustPlatform
+, fetchFromSourcehut
+, installShellFiles
+, asciidoctor
+, python3
+, xorg
+, passAlias ? false
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "passage";
