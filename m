From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wtwitch: remove dead code
Date: Tue, 25 Jul 2023 20:34:14 +0000
Message-ID: <245438.patch.9a6b05a7aae8@nixpkgs.nixlore.dev>
In-Reply-To: <245438@nixpkgs.nixlore.dev>
References: <245438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245438/commits/9a6b05a7aae835dc3ca2c911dbb486c35e3a1b74
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/wtwitch/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/video/wtwitch/default.nix b/pkgs/tools/video/wtwitch/default.nix
index e03deea51fc2..9b2a9a7be031 100644
--- a/pkgs/tools/video/wtwitch/default.nix
+++ b/pkgs/tools/video/wtwitch/default.nix
@@ -10,12 +10,10 @@
 , makeWrapper
 , mplayer
 , mpv
-, ncurses
 , procps
 , scdoc
 , stdenv
 , streamlink
-, sudo
 , vlc
 }:
 
