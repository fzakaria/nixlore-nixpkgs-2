From: "pseud0n" <palermo-phillips@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Set version
Date: Thu, 02 Feb 2023 11:59:00 +0000
Message-ID: <214165.patch.54f775071bf8@nixpkgs.nixlore.dev>
In-Reply-To: <214165@nixpkgs.nixlore.dev>
References: <214165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214165/commits/54f775071bf88534385e5e8fb4c9c3c285d678db
X-GitHub-Login: pseud0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bootloadhid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bootloadhid/default.nix b/pkgs/tools/misc/bootloadhid/default.nix
index cd0feb18ee47..549fd994750c 100644
--- a/pkgs/tools/misc/bootloadhid/default.nix
+++ b/pkgs/tools/misc/bootloadhid/default.nix
@@ -1,7 +1,7 @@
 { pkgs, lib, stdenv, fetchFromGitHub }:
 stdenv.mkDerivation rec {
   pname = "bootloadhid";
-  version = "1.0.0";
+  version = "2012-12-08";
 
   src = fetchFromGitHub {
     owner = "pseud0n";
