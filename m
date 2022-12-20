From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: fix wayland runtime dependency
Date: Tue, 20 Dec 2022 07:53:22 +0000
Message-ID: <206973.patch.e340743ed1d1@nixpkgs.nixlore.dev>
In-Reply-To: <206973@nixpkgs.nixlore.dev>
References: <206973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206973/commits/e340743ed1d1811d48eaf053dfe1b43e41d4d359
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related to https://github.com/NixOS/nixpkgs/issues/206744
---
 .../applications/networking/instant-messengers/slack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 7bd88eaa7545..6754badd207a 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -37,6 +37,7 @@
 , wayland
 , xdg-utils
 , xorg
+, wayland
 }:
 
 let
