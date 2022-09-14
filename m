From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mynewt-newtmgr: update descriptions Also removed platform specification
Date: Wed, 14 Sep 2022 21:20:34 +0000
Message-ID: <191233.patch.4b3f728f6d6c@nixpkgs.nixlore.dev>
In-Reply-To: <191233@nixpkgs.nixlore.dev>
References: <191233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191233/commits/4b3f728f6d6ccbc4669d645298fedbca28af6827
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mynewt-newtmgr/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
index afc038e96382..987b17caa1b6 100644
--- a/pkgs/tools/misc/mynewt-newtmgr/default.nix
+++ b/pkgs/tools/misc/mynewt-newtmgr/default.nix
@@ -28,11 +28,10 @@ buildGoModule rec {
     homepage = "https://mynewt.apache.org/";
     description = "Tool to communicate with devices running Mynewt OS";
     longDescription = ''
-      Newt Manager (newtmgr) is the application tool that enables a user to
-      communicate with and manage remote devices running the Mynewt OS
+      Newt Manager (newtmgr) an application that enables a user to communicate
+      with and manage remote devices running the Mynewt OS
     '';
     license = licenses.asl20;
     maintainers = with maintainers; [ bezmuth ];
-    platforms = platforms.unix;
   };
 }
