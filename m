From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/wine: syntax fix
Date: Thu, 04 Nov 2021 22:20:40 +0000
Message-ID: <144665.patch.98749ffa5fbf@nixpkgs.nixlore.dev>
In-Reply-To: <144665@nixpkgs.nixlore.dev>
References: <144665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144665/commits/98749ffa5fbfcf733ef1d82f9e75791b644f233a
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wine.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index 30d417ce9faa..c46c7d338b2e 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -1,7 +1,6 @@
-{ system ? builtins.currentSystem, pkgs ? import ../.. {
-  inherit system;
-  config = { };
-}, }:
+{ system ? builtins.currentSystem
+, pkgs ? import ../.. { inherit system; config = { }; }
+}:
 
 let
   inherit (pkgs.lib) concatMapStrings listToAttrs;
