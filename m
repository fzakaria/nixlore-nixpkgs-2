From: "thenbe" <33713262+thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/editors/glow/default.nix
Date: Mon, 25 Sep 2023 15:53:08 +0000
Message-ID: <257282.patch.ea01d14608f9@nixpkgs.nixlore.dev>
In-Reply-To: <257282@nixpkgs.nixlore.dev>
References: <257282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257282/commits/ea01d14608f95c30a540be0d59863c89151c870b
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/applications/editors/glow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
index 9876bf73e192..fde2bebe5e4e 100644
--- a/pkgs/applications/editors/glow/default.nix
+++ b/pkgs/applications/editors/glow/default.nix
@@ -2,6 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
+, stdenv
 }:
 buildGoModule rec {
   pname = "glow";
