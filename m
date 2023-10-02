From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] remove from nativeBuildInputs
Date: Mon, 02 Oct 2023 03:54:46 +0000
Message-ID: <258516.patch.73f926dedf50@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/73f926dedf50c8c41205659900f53fde572a0656
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/duckstation/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index 319edd9cbdf5..7ebdedb3b94f 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation {
     pkg-config
     qttools
     wrapQtAppsHook
-    libbacktrace
   ]
   ++ lib.optionals enableWayland [
     extra-cmake-modules
