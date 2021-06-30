From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dino: remove unused argument
Date: Wed, 30 Jun 2021 16:16:35 +0000
Message-ID: <128792.patch.203a4deeb81e@nixpkgs.nixlore.dev>
In-Reply-To: <128792@nixpkgs.nixlore.dev>
References: <128792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128792/commits/203a4deeb81e69d142da2e0828381a913cea212f
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This argument was forgotten in 70173c1519118a5ec79b8e7969b2f91c78e8c297, where the need for fetchpatch was removed.
---
 pkgs/applications/networking/instant-messengers/dino/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index d4332c0265c5..7f0127c28fd8 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -4,7 +4,6 @@
 , xorg, libXdmcp, libxkbcommon
 , libnotify, libsoup, libgee
 , librsvg, libsignal-protocol-c
-, fetchpatch
 , libgcrypt
 , epoxy
 , at-spi2-core
