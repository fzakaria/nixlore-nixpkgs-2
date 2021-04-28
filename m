From: "Reed" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shticker-book-unwritten: add libXcursor runtime dependency
Date: Wed, 28 Apr 2021 03:13:42 +0000
Message-ID: <120968.patch.8db3f963e1dc@nixpkgs.nixlore.dev>
In-Reply-To: <120968@nixpkgs.nixlore.dev>
References: <120968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120968/commits/8db3f963e1dcf6f7d160c5f2c537570a3f266256
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shticker-book-unwritten/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/shticker-book-unwritten/default.nix b/pkgs/games/shticker-book-unwritten/default.nix
index dd286ce09415..0179c7c86e87 100644
--- a/pkgs/games/shticker-book-unwritten/default.nix
+++ b/pkgs/games/shticker-book-unwritten/default.nix
@@ -8,6 +8,7 @@ in buildFHSUserEnv {
   targetPkgs = pkgs: with pkgs; [
       alsaLib
       xorg.libX11
+      xorg.libXcursor
       xorg.libXext
       libglvnd
       shticker-book-unwritten-unwrapped
