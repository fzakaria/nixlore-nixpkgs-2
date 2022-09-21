From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stylua: add comment explaining default features
Date: Wed, 21 Sep 2022 18:16:37 +0000
Message-ID: <192279.patch.87c2eb253b27@nixpkgs.nixlore.dev>
In-Reply-To: <192279@nixpkgs.nixlore.dev>
References: <192279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192279/commits/87c2eb253b27005cd2045df83ce62a2d1392937f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 pkgs/development/tools/stylua/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/stylua/default.nix b/pkgs/development/tools/stylua/default.nix
index 305311afcc52..ffa548ec377e 100644
--- a/pkgs/development/tools/stylua/default.nix
+++ b/pkgs/development/tools/stylua/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+  # lua54 implies lua52/lua53
 , features ? [ "lua54" "luau" ]
 }:
 
