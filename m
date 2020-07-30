From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-chroot: add cacert
Date: Thu, 30 Jul 2020 22:36:22 +0000
Message-ID: <94264.patch.1b2b6b3c2a55@nixpkgs.nixlore.dev>
In-Reply-To: <94264@nixpkgs.nixlore.dev>
References: <94264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94264/commits/1b2b6b3c2a55ae96bd39817ab240fa3f5d58d290
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 56e1a09f36e8..51061b172da8 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -19,6 +19,7 @@ let
       # Needed for operating system detection until
       # https://github.com/ValveSoftware/steam-for-linux/issues/5909 is resolved
       lsb-release
+      cacert
       # Errors in output without those
       pciutils
       python2
