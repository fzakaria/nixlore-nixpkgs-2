From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oculante: remove duplicate build input
Date: Tue, 02 May 2023 19:45:05 +0000
Message-ID: <229532.patch.b8d9c8a7efab@nixpkgs.nixlore.dev>
In-Reply-To: <229532@nixpkgs.nixlore.dev>
References: <229532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229532/commits/b8d9c8a7efab3186bd55b95d44781b67f9714ac4
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/oculante/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
index 427253dfc3df..daf57b50f449 100644
--- a/pkgs/applications/graphics/oculante/default.nix
+++ b/pkgs/applications/graphics/oculante/default.nix
@@ -49,7 +49,6 @@ rustPlatform.buildRustPackage rec {
   ] ++ lib.optionals stdenv.isLinux [
     libGL
     libX11
-    libX11
     libXcursor
     libXi
     libXrandr
