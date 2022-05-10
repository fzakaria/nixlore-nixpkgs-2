From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcshist: use webarchive of source tgz
Date: Tue, 10 May 2022 14:02:39 +0000
Message-ID: <172339.patch.5158521ced3b@nixpkgs.nixlore.dev>
In-Reply-To: <172339@nixpkgs.nixlore.dev>
References: <172339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172339/commits/5158521ced3b8b2a7586eeb5497e7965750434ab
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archive has no version and is not reproducible. I doubt version 1.05
would ever appear, but still.

Suggested-By: @SuperSandro2000
---
 pkgs/applications/version-management/rcshist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/rcshist/default.nix b/pkgs/applications/version-management/rcshist/default.nix
index cd1769722779..a9c7bbefc131 100644
--- a/pkgs/applications/version-management/rcshist/default.nix
+++ b/pkgs/applications/version-management/rcshist/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
   version = "1.04";
 
   src = fetchurl {
-    url = "https://invisible-island.net/datafiles/release/rcshist.tar.gz";
+    url = "https://web.archive.org/web/20220508220019/https://invisible-island.net/datafiles/release/rcshist.tar.gz";
     sha256 = "01ab3xwgm934lxr8bm758am3vxwx4hxx7cc9prbgqj5nh30vdg1n";
   };
 
