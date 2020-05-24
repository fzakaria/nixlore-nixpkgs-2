From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] comment
Date: Sun, 24 May 2020 10:51:57 +0000
Message-ID: <88767.patch.8fca5b8bbcd5@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/8fca5b8bbcd5c9c5597f331d9299aa47fd88bb3f
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh-ui.nix     | 3 ---
 pkgs/applications/misc/phoc/default.nix | 1 +
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
index 824214965431..7db41df4bd10 100644
--- a/nixos/modules/programs/phosh-ui.nix
+++ b/nixos/modules/programs/phosh-ui.nix
@@ -42,9 +42,6 @@ in
     # https://source.puri.sm/Librem5/phosh/-/issues/303
     security.pam.services.phosh = {
       text = ''
-        #
-        # /etc/pam.d/phosh - Phosh login
-        #
         auth    requisite       pam_nologin.so
         auth    required        pam_succeed_if.so user != root quiet_success
         auth    required        pam_securetty.so
diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index 5173fe51e2a5..36e668dd1c0c 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     gnome3.gnome-desktop
+    # For keybindings settings schemas
     gnome3.mutter
     wayland
     wlroots
