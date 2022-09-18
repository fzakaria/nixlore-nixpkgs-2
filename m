From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/editors/hmm/default.nix
Date: Sun, 18 Sep 2022 18:04:48 +0000
Message-ID: <191826.patch.2fc9a38675b2@nixpkgs.nixlore.dev>
In-Reply-To: <191826@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826/commits/2fc9a38675b22ca7899a16f8962cf4b0496c70ae
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: cafkafk <89321978+cafkafk@users.noreply.github.com>
---
 pkgs/applications/editors/hmm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
index 07443ea06c5b..8cebf3c51d3c 100644
--- a/pkgs/applications/editors/hmm/default.nix
+++ b/pkgs/applications/editors/hmm/default.nix
@@ -5,6 +5,7 @@
 , ncurses
 , coreutils
 , xclip
+, fetchFromGitHub
 }:
 
 stdenv.mkDerivation rec {
