From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] drop unnecessary name assignment
Date: Tue, 10 Nov 2020 14:55:58 +0000
Message-ID: <103316.patch.f99b55bcd0d3@nixpkgs.nixlore.dev>
In-Reply-To: <103316@nixpkgs.nixlore.dev>
References: <103316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103316/commits/f99b55bcd0d3b871df3ba6809442648ccff7ad17
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/parsing/bisonc++/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/bisonc++/default.nix b/pkgs/development/tools/parsing/bisonc++/default.nix
index f19d1c748387..1fed6e0e3a0f 100644
--- a/pkgs/development/tools/parsing/bisonc++/default.nix
+++ b/pkgs/development/tools/parsing/bisonc++/default.nix
@@ -2,7 +2,6 @@
 , yodl, icmake, flexcpp, bobcat
 }:
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   pname = "bisonc++";
   version = "6.04.00";
 
