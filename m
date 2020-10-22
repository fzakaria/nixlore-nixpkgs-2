From: "Francois Marier" <francois@fmarier.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] safe-rm: Update git repository
Date: Thu, 22 Oct 2020 14:50:42 +0000
Message-ID: <101386.patch.85e8819555ed@nixpkgs.nixlore.dev>
In-Reply-To: <101386@nixpkgs.nixlore.dev>
References: <101386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101386/commits/85e8819555edd4b547fcfde0afae15bf12708564
X-GitHub-Login: fmarier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitorious is long gone and the upstream repository is now on Launchpad: https://code.launchpad.net/safe-rm
---
 pkgs/tools/system/safe-rm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/safe-rm/default.nix b/pkgs/tools/system/safe-rm/default.nix
index 571f70e0756c..e163396acac5 100644
--- a/pkgs/tools/system/safe-rm/default.nix
+++ b/pkgs/tools/system/safe-rm/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "0.12";
 
   src = fetchgit {
-    url = "https://gitorious.org/safe-rm/mainline.git";
+    url = "https://git.launchpad.net/safe-rm";
     rev = "refs/tags/${pname}-${version}";
     sha256 = "0zkmwxyl1870ar6jr9h537vmqgkckqs9jd1yv6m4qqzdsmg5gdbq";
   };
