From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xorg.libxcvt.meta.homepage: init
Date: Wed, 27 Sep 2023 19:07:18 +0000
Message-ID: <257705.patch.9875f8661b95@nixpkgs.nixlore.dev>
In-Reply-To: <257705@nixpkgs.nixlore.dev>
References: <257705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257705/commits/9875f8661b95b0f42bad7d8d2622d77142dd1a06
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 036280f41c3a..16bcc3d0db05 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -137,6 +137,7 @@ self: super:
 
   libxcvt = super.libxcvt.overrideAttrs ({ meta ? {}, ... }: {
     meta = meta // {
+      homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcvt";
       mainProgram = "cvt";
       badPlatforms = meta.badPlatforms or [] ++ [
         lib.systems.inspect.platformPatterns.isStatic
