From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fennel: 0.10.0 -> 1.0.0
Date: Tue, 16 Nov 2021 01:41:53 +0000
Message-ID: <146202.patch.f1c183531161@nixpkgs.nixlore.dev>
In-Reply-To: <146202@nixpkgs.nixlore.dev>
References: <146202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146202/commits/f1c183531161fbc5c4d0f805b88a1a51d294760a
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~technomancy/fennel/tree/1.0.0/changelog.md#100--2021-11-14

Resolves #146076
---
 pkgs/development/compilers/fennel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/fennel/default.nix b/pkgs/development/compilers/fennel/default.nix
index bae976a9b68f..ec6b3d619e1c 100644
--- a/pkgs/development/compilers/fennel/default.nix
+++ b/pkgs/development/compilers/fennel/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fennel";
-  version = "0.10.0";
+  version = "1.0.0";
 
   src = fetchFromSourcehut {
     owner = "~technomancy";
     repo = pname;
     rev = version;
-    sha256 = "sha256-/xCnaDNZJTBGxIgjPUVeEyMVeRWg8RCNuo5nPpLrJXY=";
+    sha256 = "sha256-HhxFTWC1gBY76pQzhn6EdgYHpYQr9zkUox0r4YC7mTQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
