From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckstation: 0.pre+date=2021-12-16 -> 0.pre+date=2022-01-18
Date: Wed, 02 Feb 2022 11:59:25 +0000
Message-ID: <157838.patch.c559795c0fd8@nixpkgs.nixlore.dev>
In-Reply-To: <157838@nixpkgs.nixlore.dev>
References: <157838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157838/commits/c559795c0fd8c784f890520f1a4949b85bcbcf69
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/duckstation/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
index bbe4819246a2..8e4d909a724a 100644
--- a/pkgs/misc/emulators/duckstation/default.nix
+++ b/pkgs/misc/emulators/duckstation/default.nix
@@ -21,13 +21,13 @@
 
 mkDerivation rec {
   pname = "duckstation";
-  version = "0.pre+date=2021-12-16";
+  version = "0.pre+date=2022-01-18";
 
   src = fetchFromGitHub {
     owner = "stenzek";
     repo = pname;
-    rev = "59cb7c03432f5f8d9f6283c71a34825d05e118c6";
-    sha256 = "sha256-vF3YEpicbwCtR6QW2huNk0+pJ7BBjn/x9/Ae1c00gN4=";
+    rev = "51041e47f70123eda41d999701f5651830a0a95e";
+    sha256 = "sha256-nlF6ctDU8KCK7MN2pniPLLqUbPUygX9rl0hjzVQ+mPo=";
   };
 
   nativeBuildInputs = [
