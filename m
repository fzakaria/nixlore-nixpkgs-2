From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] root: remove GSL from the buildInputs
Date: Fri, 07 Jan 2022 01:21:50 +0000
Message-ID: <153787.patch.21baa13a41c0@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787/commits/21baa13a41c0a662ddea11a673b5e2297c5806f4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 225a81f1f66a..ae06bf5aef3a 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -8,7 +8,6 @@
 , ftgl
 , gl2ps
 , glew
-, gsl
 , libX11
 , libXpm
 , libXft
@@ -59,7 +58,6 @@ stdenv.mkDerivation rec {
     llvm_9
     lz4
     xz
-    gsl
     xxHash
     libAfterImage
     giflib
