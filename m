From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onionshare: add meek support
Date: Mon, 24 Jan 2022 18:33:18 +0000
Message-ID: <156576.patch.c6a1753cf068@nixpkgs.nixlore.dev>
In-Reply-To: <156576@nixpkgs.nixlore.dev>
References: <156576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156576/commits/c6a1753cf068811d2cea58c88bbd5ceca38dae34
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/onionshare/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index e7b661ae6ae7..8c7371b5916f 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -20,6 +20,7 @@
 , requests
 , unidecode
 , tor
+, meek
 , obfs4
 , snowflake
 }:
@@ -57,9 +58,6 @@ let
     maintainers = with maintainers; [ lourkeur ];
   };
 
-  # TODO: package meek https://support.torproject.org/glossary/meek/
-  meek = "/meek-not-available";
-
 in
 rec {
   onionshare = buildPythonApplication {
