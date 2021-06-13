From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/markdown-anki-decks/default.nix
Date: Sun, 13 Jun 2021 19:47:40 +0000
Message-ID: <126782.patch.9bc2a2e2651b@nixpkgs.nixlore.dev>
In-Reply-To: <126782@nixpkgs.nixlore.dev>
References: <126782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126782/commits/9bc2a2e2651bb3ee21aab6d08cfa30508af8984d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/markdown-anki-decks/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/markdown-anki-decks/default.nix b/pkgs/tools/misc/markdown-anki-decks/default.nix
index 0ee7618686af..d74eb84dc340 100644
--- a/pkgs/tools/misc/markdown-anki-decks/default.nix
+++ b/pkgs/tools/misc/markdown-anki-decks/default.nix
@@ -1,6 +1,5 @@
-{
-  lib,
-  python3,
+{ lib
+, python3
 }:
 
 python3.pkgs.buildPythonApplication rec {
