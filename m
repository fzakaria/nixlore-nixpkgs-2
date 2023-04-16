From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celt: split headers to "dev" output
Date: Sun, 16 Apr 2023 10:18:35 +0000
Message-ID: <226440.patch.c3fa78ba8b18@nixpkgs.nixlore.dev>
In-Reply-To: <226440@nixpkgs.nixlore.dev>
References: <226440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226440/commits/c3fa78ba8b1820202106dab9255fdb6a590ec28b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/celt/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/celt/generic.nix b/pkgs/development/libraries/celt/generic.nix
index 3b47b1d5e72b..1ddc016d66b1 100644
--- a/pkgs/development/libraries/celt/generic.nix
+++ b/pkgs/development/libraries/celt/generic.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation {
 
   inherit src;
 
+  outputs = [ "out" "dev" ];
+
   inherit prePatch;
 
   buildInputs = []
