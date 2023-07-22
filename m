From: "Finn Krein" <finn@krein.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-terminal-exec: Correct version to unstable-2023-05-12
Date: Sat, 22 Jul 2023 19:31:28 +0000
Message-ID: <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
In-Reply-To: <244886@nixpkgs.nixlore.dev>
References: <244886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244886/commits/9f37bdf2879ba229f42d298c29725d81ea154f55
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tungsten842 <quantmint@protonmail.com>
---
 .../terminal-emulators/xdg-terminal-exec/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
index 9c88e7b6f42c..2372a074786a 100644
--- a/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
+++ b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchFromGitHub, bash }:
 stdenv.mkDerivation rec {
   pname = "xdg-terminal-exec";
-  version = "0.1.0";
+  version = "unstable-2023-05-12";
 
   src = fetchFromGitHub {
     owner = "Vladimir-csp";
