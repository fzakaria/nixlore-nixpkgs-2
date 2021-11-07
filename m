From: "rewine" <LHongXu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Sun, 07 Nov 2021 16:39:19 +0000
Message-ID: <144992.patch.7f944924b024@nixpkgs.nixlore.dev>
In-Reply-To: <144992@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992/commits/7f944924b024be6407105281e7a7bb24cf952760
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/srain/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
index 92c74e76ffc2..0221c23fdbfb 100644
--- a/pkgs/applications/networking/irc/srain/default.nix
+++ b/pkgs/applications/networking/irc/srain/default.nix
@@ -17,10 +17,10 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ 
-    meson ninja pkg-config 
-    gettext appstream-glib 
+    meson ninja pkg-config
+    gettext appstream-glib
     makeWrapper wrapGAppsHook
-    python3Packages.sphinx   
+    python3Packages.sphinx
   ];
 
   buildInputs = [
