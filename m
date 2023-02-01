From: "Matthew Leach" <matthew@theleachfamily.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/graphics/rawtherapee/default.nix
Date: Wed, 01 Feb 2023 19:28:56 +0000
Message-ID: <214033.patch.0aefa7402a38@nixpkgs.nixlore.dev>
In-Reply-To: <214033@nixpkgs.nixlore.dev>
References: <214033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214033/commits/0aefa7402a381d0482e709ee53a59f4ddae8e769
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/graphics/rawtherapee/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 2cbdd88b25d7..3ef34d78ffb5 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
 
   # Disable upstream-enforced bundling on macOS.
-  patches = lib.optionals stdenv.isDarwin [ ./do-not-bundle.patch ];
+  patches = [ ./do-not-bundle.patch ];
 
   buildInputs = [
     pixman libpthreadstubs gtkmm3 libXau libXdmcp
