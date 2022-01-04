From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgx: Update repo URL
Date: Tue, 04 Jan 2022 08:35:50 +0000
Message-ID: <153455.patch.e47955330f30@nixpkgs.nixlore.dev>
In-Reply-To: <153455@nixpkgs.nixlore.dev>
References: <153455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153455/commits/e47955330f30eb28d016539ffaa97498fec27480
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KGX has been rebranded to GNOME Console with the repo moved without
a redirect. We aren't changing the name since we are still using an
old version before the rebrand, with the update blocked by `vte`
(https://github.com/NixOS/nixpkgs/pull/142731#issuecomment-961294830).
---
 pkgs/applications/terminal-emulators/kgx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/kgx/default.nix b/pkgs/applications/terminal-emulators/kgx/default.nix
index dc5c651d50a5..28589591ab12 100644
--- a/pkgs/applications/terminal-emulators/kgx/default.nix
+++ b/pkgs/applications/terminal-emulators/kgx/default.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation {
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
-    owner = "ZanderBrown";
-    repo = "kgx";
+    owner = "GNOME";
+    repo = "console";
     rev = "105adb6a8d09418a3ce622442aef6ae623dee787";
     sha256 = "0m34y0nbcfkyicb40iv0iqaq6f9r3f66w43lr803j3351nxqvcz2";
   };
@@ -68,7 +68,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Simple user-friendly terminal emulator for the GNOME desktop";
-    homepage = "https://gitlab.gnome.org/ZanderBrown/kgx";
+    homepage = "https://gitlab.gnome.org/GNOME/console";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ zhaofengli ];
     platforms = platforms.linux;
