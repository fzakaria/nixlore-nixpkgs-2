From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/misc/dejagnu/default.nix
Date: Sun, 10 Oct 2021 19:25:58 +0000
Message-ID: <141206.patch.fbb97444c3ab@nixpkgs.nixlore.dev>
In-Reply-To: <141206@nixpkgs.nixlore.dev>
References: <141206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141206/commits/fbb97444c3abbc774900787bffe83d2ef99fdb1b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/development/tools/misc/dejagnu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/dejagnu/default.nix b/pkgs/development/tools/misc/dejagnu/default.nix
index 12d0cd11d608..45edeb89a9c7 100644
--- a/pkgs/development/tools/misc/dejagnu/default.nix
+++ b/pkgs/development/tools/misc/dejagnu/default.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   # dejagnu-1.6.3 can't successfully run tests in source tree:
   #   https://wiki.linuxfromscratch.org/lfs/ticket/4871
   preConfigure = ''
-    mkdir BuildDir
-    cd BuildDir
+    mkdir build
+    cd build
   '';
   configureScript = "../configure";
 
