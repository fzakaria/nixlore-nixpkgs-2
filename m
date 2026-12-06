From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mate-notification-daemon: enable strictDeps
Date: Sun, 06 Dec 2026 15:03:43 +0000
Message-ID: <598335.patch.32b822223174@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/32b8222231749665f0f10a8b54faec4abcbb1b80
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-notification-daemon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mate-notification-daemon/package.nix b/pkgs/by-name/ma/mate-notification-daemon/package.nix
index e2fa4aef56d0..ae8a0d71890b 100644
--- a/pkgs/by-name/ma/mate-notification-daemon/package.nix
+++ b/pkgs/by-name/ma/mate-notification-daemon/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6N6lD63JL9xAtALn9URjYiCEhMZBC9TfIsrdalyY3YY=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
@@ -51,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libwnck
     gtk-layer-shell
     gtk3
+    libxml2
     mate-desktop
     mate-panel
   ];
