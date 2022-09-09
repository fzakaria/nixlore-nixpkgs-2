From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] use `buildGoModule` instead of `buildGo118Module` since nixpkgs defaults to it by default
Date: Fri, 09 Sep 2022 09:45:10 +0000
Message-ID: <190467.patch.c38c8f13b725@nixpkgs.nixlore.dev>
In-Reply-To: <190467@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467/commits/c38c8f13b7257c27625f09173135f04169610d24
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/octosql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
index a270af534e15..f6b77d8d581d 100644
--- a/pkgs/tools/misc/octosql/default.nix
+++ b/pkgs/tools/misc/octosql/default.nix
@@ -1,11 +1,11 @@
 { lib
-, buildGo118Module
+, buildGoModule
 , fetchFromGitHub
 }:
 
 with lib;
 
-buildGo118Module rec {
+buildGoModule rec {
   pname = "octosql";
   version = "0.9.3";
 
