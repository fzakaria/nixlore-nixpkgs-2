From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fractal: don't mark as broken
Date: Sun, 21 Mar 2021 05:14:27 +0000
Message-ID: <117098.patch.bbecd2a7a166@nixpkgs.nixlore.dev>
In-Reply-To: <117098@nixpkgs.nixlore.dev>
References: <117098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117098/commits/bbecd2a7a1660e28ef98f4b1d73df3013a809871
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/116324
---
 .../networking/instant-messengers/fractal/default.nix           | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
index ca6537fdfb53..23a4aebb0265 100644
--- a/pkgs/applications/networking/instant-messengers/fractal/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fractal/default.nix
@@ -88,8 +88,6 @@ stdenv.mkDerivation rec {
     description = "Matrix group messaging app";
     homepage = "https://gitlab.gnome.org/GNOME/fractal";
     license = licenses.gpl3;
-    # couldn't read /build/source/build/podcasts-gtk/resources/resources.gresource: No such file or directory (os error 2)
-    broken = true;
     maintainers = with maintainers; [ dtzWill worldofpeace ];
   };
 }
