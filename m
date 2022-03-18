From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-12_x: 12.22.10 -> 12.22.11
Date: Fri, 18 Mar 2022 12:19:17 +0000
Message-ID: <164703.patch.843488387bba@nixpkgs.nixlore.dev>
In-Reply-To: <164703@nixpkgs.nixlore.dev>
References: <164703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164703/commits/843488387bba95281de24ee2d2a578c81a456e13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v12.nix b/pkgs/development/web/nodejs/v12.nix
index f353fa9bbc6f..5ed8913f7e9e 100644
--- a/pkgs/development/web/nodejs/v12.nix
+++ b/pkgs/development/web/nodejs/v12.nix
@@ -8,7 +8,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "12.22.10";
-    sha256 = "sha256-rUyIkdVKLJu2r0NpVt7q1ZhrlpiwbmxtYW3kKc+1OTo=";
+    version = "12.22.11";
+    sha256 = "1wfng3p06ypskg27hk1kwhilac6swdlamaw38iqqj7svzlkdm0ay";
     patches = lib.optional stdenv.isDarwin ./bypass-xcodebuild.diff;
   }
