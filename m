From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma: 2.4.0 -> 2.7.0
Date: Mon, 27 Mar 2023 18:45:46 +0000
Message-ID: <223427.patch.51a944f2fb1a@nixpkgs.nixlore.dev>
In-Reply-To: <223427@nixpkgs.nixlore.dev>
References: <223427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223427/commits/51a944f2fb1a0e716f1dabf78cf68264ab576af7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alecthomas/chroma/releases/tag/v2.5.0
https://github.com/alecthomas/chroma/releases/tag/v2.6.0
https://github.com/alecthomas/chroma/releases/tag/v2.7.0
---
 pkgs/tools/text/chroma/default.nix | 4 ++--
 pkgs/tools/text/chroma/src.json    | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
index fd2462d52284..86e5fe76923e 100644
--- a/pkgs/tools/text/chroma/default.nix
+++ b/pkgs/tools/text/chroma/default.nix
@@ -6,7 +6,7 @@ in
 
 buildGoModule rec {
   pname = "chroma";
-  version = "2.4.0";
+  version = "2.7.0";
 
   # To update:
   # nix-prefetch-git --rev v${version} https://github.com/alecthomas/chroma.git > src.json
@@ -17,7 +17,7 @@ buildGoModule rec {
     inherit (srcInfo) sha256;
   };
 
-  vendorSha256 = "02malb9qilixhdjrdd8bf0yml1c2rkvfvdmr25b4xdv0vwvgb9gg";
+  vendorSha256 = "0kw53983bjrmh9nk2xcv4d9104krxnc1jh1g44xjmaq8i6f3q0k1";
 
   modRoot = "./cmd/chroma";
 
diff --git a/pkgs/tools/text/chroma/src.json b/pkgs/tools/text/chroma/src.json
index a7b2e841243c..4b0a5aeb8eba 100644
--- a/pkgs/tools/text/chroma/src.json
+++ b/pkgs/tools/text/chroma/src.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/alecthomas/chroma.git",
-  "rev": "aecedef97da5c01d46cd3c8b427df5aae92b3089",
-  "date": "2022-11-15T18:57:46+11:00",
-  "path": "/nix/store/fnwldb1pkdws3rqj7y4cs1rk93ar6kqr-chroma",
-  "sha256": "0l5x256d6v1089ww8cxhd6bwav58rbwj76av2x1vld3n3w4j3148",
+  "rev": "b9e37581208ea7d7f167c59e6f635721617c381b",
+  "date": "2023-03-21T13:55:45+11:00",
+  "path": "/nix/store/52c919gjqdwva73ajwz11iv5gg18vi8y-chroma",
+  "sha256": "0i4ck23gn0v7x6r8wa2k7qiwhxpxqqnaknb9iy9rz8pjcj14ai75",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
