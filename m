From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add linol to ligo
Date: Thu, 30 Mar 2023 20:54:34 +0000
Message-ID: <223962.patch.d4a6afe50e48@nixpkgs.nixlore.dev>
In-Reply-To: <223962@nixpkgs.nixlore.dev>
References: <223962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223962/commits/d4a6afe50e48962aadc212c85d11aa4d2ca9d31d
X-GitHub-Login: Marigold-infrabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index b38687379b6b..98c5f868168b 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -68,6 +68,8 @@ ocamlPackages.buildDunePackage rec {
     lambda-term
     tar-unix
     parse-argv
+    linol
+    linol-lwt
 
     # Test helpers deps
     qcheck
