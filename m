From: "gfrascadorio" <gfrascadorio@sharklasers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] xprintidle-ng: latest gnulib requires autoconf 2.64
Date: Sun, 11 Jul 2021 02:02:04 +0000
Message-ID: <129904.patch.1d8caaff1ccb@nixpkgs.nixlore.dev>
In-Reply-To: <129904@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904/commits/1d8caaff1ccb7b94a2adb8629aa84eff5a422343
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xprintidle-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xprintidle-ng/default.nix b/pkgs/tools/X11/xprintidle-ng/default.nix
index 758450d36545..61e48de7f5e1 100644
--- a/pkgs/tools/X11/xprintidle-ng/default.nix
+++ b/pkgs/tools/X11/xprintidle-ng/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace configure.ac \
-      --replace "AC_PREREQ([2.62])" "AC_PREREQ([2.63])"
+      --replace "AC_PREREQ([2.62])" "AC_PREREQ([2.64])"
   '';
 
   nativeBuildInputs = [
