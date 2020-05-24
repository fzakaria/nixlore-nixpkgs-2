From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] removed 'dontUseCmakeConfigure = true;'
Date: Sun, 24 May 2020 10:51:55 +0000
Message-ID: <88767.patch.c3d87d94878d@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/c3d87d94878d8fd73459c416af9f5a2ce8d2ec46
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/phoc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index e8d42e55d0f9..5173fe51e2a5 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -49,8 +49,6 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-I${libdrm.dev}/include/libdrm/";
 
-  dontUseCmakeConfigure = true;
-
   mesonFlags = ["-Dembed-wlroots=disabled"];
 
   postInstall = ''
