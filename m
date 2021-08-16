From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-git: clearify dependency
Date: Mon, 16 Aug 2021 03:29:57 +0000
Message-ID: <134287.patch.e196a3eb325f@nixpkgs.nixlore.dev>
In-Reply-To: <134287@nixpkgs.nixlore.dev>
References: <134287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134287/commits/e196a3eb325f52b0b6689ea10c0bb967d2e2f29a
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the actual dependency is libudev
---
 pkgs/games/oh-my-git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/oh-my-git/default.nix b/pkgs/games/oh-my-git/default.nix
index e1147d1b48c1..881935279fe4 100644
--- a/pkgs/games/oh-my-git/default.nix
+++ b/pkgs/games/oh-my-git/default.nix
@@ -20,7 +20,7 @@
 , libglvnd
 , libpulseaudio
 , zlib
-, udev
+, udev # for libudev
 }:
 
 stdenv.mkDerivation rec {
