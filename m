From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtk-layer-shell: mark platforms linux only
Date: Thu, 19 Jan 2023 02:19:33 +0000
Message-ID: <211502.patch.bbe05792caa3@nixpkgs.nixlore.dev>
In-Reply-To: <211502@nixpkgs.nixlore.dev>
References: <211502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211502/commits/bbe05792caa303fa283b8546b37c376325245ec9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as the required dependency wayland-client is only available on linux
---
 pkgs/development/libraries/gtk-layer-shell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk-layer-shell/default.nix b/pkgs/development/libraries/gtk-layer-shell/default.nix
index 1c946ec34678..92fc02bfa2c9 100644
--- a/pkgs/development/libraries/gtk-layer-shell/default.nix
+++ b/pkgs/development/libraries/gtk-layer-shell/default.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation rec {
     description = "A library to create panels and other desktop components for Wayland using the Layer Shell protocol";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ eonpatapon ];
-    platforms = platforms.unix;
+    platforms = platforms.linux;
   };
 }
