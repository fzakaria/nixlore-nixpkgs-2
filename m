From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] bluez: enable strictDeps
Date: Sun, 13 Dec 2026 20:14:12 +0000
Message-ID: <601993.patch.66abd3a9e64d@nixpkgs.nixlore.dev>
In-Reply-To: <601993@nixpkgs.nixlore.dev>
References: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993/commits/66abd3a9e64d6d8f94c5109176a98d383df7df04
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 72605eee52f6..520d7d731839 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     udev
   ];
+  strictDeps = true;
 
   nativeBuildInputs = [
     autoreconfHook
