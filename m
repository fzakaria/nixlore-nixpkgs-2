From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix duplicate udev, rebase on unstable until finished
Date: Mon, 19 Jul 2021 18:38:49 +0000
Message-ID: <130652.patch.41b5d74d6388@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652/commits/41b5d74d6388de6f093e95a42311e4b6312171ec
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password-gui/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index 5c9bc5a03210..296033ba9a49 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -30,7 +30,6 @@
 , systemd
 , udev
 , xdg-utils
-, udev
 , xorg
 }:
 stdenv.mkDerivation rec {
