From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/gxkb/default.nix
Date: Sun, 07 Mar 2021 10:49:30 +0000
Message-ID: <115323.patch.c52c5cde0fab@nixpkgs.nixlore.dev>
In-Reply-To: <115323@nixpkgs.nixlore.dev>
References: <115323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115323/commits/c52c5cde0fab2bbddc0d32bdf57f144844de9eb7
X-GitHub-Login: omgbebebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gxkb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gxkb/default.nix b/pkgs/applications/misc/gxkb/default.nix
index 9068ecb9269c..8f6284c7d606 100644
--- a/pkgs/applications/misc/gxkb/default.nix
+++ b/pkgs/applications/misc/gxkb/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config autoreconfHook ];
   buildInputs = [ gtk3 libwnck3 libxklavier ] ++ lib.optional appindicatorSupport libayatana-appindicator-gtk3;
 
-  configureFlags = lib.optional appindicatorSupport  "--enable-appindicator=yes";
+  configureFlags = lib.optional appindicatorSupport "--enable-appindicator=yes";
   outputs = [ "out" "man" ];
 
   meta = with lib; {
