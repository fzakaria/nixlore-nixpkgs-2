From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] xorg.libxcvt.meta.homepage: init
Date: Thu, 05 Oct 2023 18:01:33 +0000
Message-ID: <259230.patch.b369092b3b93@nixpkgs.nixlore.dev>
In-Reply-To: <259230@nixpkgs.nixlore.dev>
References: <259230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259230/commits/b369092b3b93db8949191f708cd5a6241f26f24e
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 130afdb480bd..1a8c59deebff 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -136,6 +136,7 @@ self: super:
 
   libxcvt = super.libxcvt.overrideAttrs ({ meta ? {}, ... }: {
     meta = meta // {
+      homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcvt";
       mainProgram = "cvt";
       badPlatforms = meta.badPlatforms or [] ++ [
         lib.systems.inspect.platformPatterns.isStatic
