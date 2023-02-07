From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] Remove -msse2 flag
Date: Tue, 07 Feb 2023 17:08:22 +0000
Message-ID: <215158.patch.e30e3a4d2108@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/e30e3a4d21084d02aa4412e035403c942844fcfb
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opensmalltalk-vm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index fc1d872916ca..37633d0cb18f 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -152,7 +152,7 @@ let
         vmName = "newspeak.cog.spur";
         scriptName = "newspeak";
         configureFlagsArray = ''(
-          CFLAGS="-DNDEBUG -DDEBUGVM=0 -msse2"
+          CFLAGS="-DNDEBUG -DDEBUGVM=0"
         )'';
         configureFlags = [
           "--with-vmversion=5.0"
@@ -167,7 +167,7 @@ let
         vmName = "squeak.cog.spur";
         scriptName = "squeak";
         configureFlagsArray = ''(
-          CFLAGS="-DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
+          CFLAGS="-DNDEBUG -DDEBUGVM=0 -DCOGMTVM=0"
         )'';
         configureFlags = [
           "--with-vmversion=5.0"
