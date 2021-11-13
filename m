From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apr: run tests
Date: Sat, 13 Nov 2021 11:28:04 +0000
Message-ID: <145740.patch.aa32ae2e596c@nixpkgs.nixlore.dev>
In-Reply-To: <145740@nixpkgs.nixlore.dev>
References: <145740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145740/commits/aa32ae2e596ca2841a25d13562b6cb5c78c99bc2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/apr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
index 2d51706e9f77..0292fb223e7c 100644
--- a/pkgs/development/libraries/apr/default.nix
+++ b/pkgs/development/libraries/apr/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
   # - Regenerate for cross fix patch
   nativeBuildInputs = [ autoreconfHook ];
 
+  doCheck = true;
+
   enableParallelBuilding = true;
 
   meta = with lib; {
