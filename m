From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages: remove imports of files that no longer exist
Date: Mon, 17 Jan 2022 15:37:52 +0000
Message-ID: <155389.patch.904c5dc94ff0@nixpkgs.nixlore.dev>
In-Reply-To: <155389@nixpkgs.nixlore.dev>
References: <155389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155389/commits/904c5dc94ff038bd742950de3aa248567d2ae032
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 4ef13ef604f6..4a15b64da09f 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -174,10 +174,6 @@ with self; with super; {
 
   vcrpy = callPackage ../development/python2-modules/vcrpy { };
 
-  yenc = callPackage ../development/python2-modules/yenc { };
-
-  yt = callPackage ../development/python2-modules/yt { };
-
   zeek = disabled super.zeek;
 
   zipp = callPackage ../development/python2-modules/zipp { };
