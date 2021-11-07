From: "rewine" <LHongXu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rm trailing whitespace
Date: Sun, 07 Nov 2021 16:39:20 +0000
Message-ID: <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
In-Reply-To: <144992@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992/commits/8ea080fa359139a4941a44270bf4114758b28ab7
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/srain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
index 0221c23fdbfb..e91a362c5e16 100644
--- a/pkgs/applications/networking/irc/srain/default.nix
+++ b/pkgs/applications/networking/irc/srain/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "14s0h5wgvlkdylnjis2fa7m835142jzw0d0yqjnir1wqnwmq1rld";
   };
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     meson ninja pkg-config
     gettext appstream-glib
     makeWrapper wrapGAppsHook
