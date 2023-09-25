From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] fluffychat: use 'pname' instead of 'name'
Date: Mon, 25 Sep 2023 00:43:51 +0000
Message-ID: <257166.patch.c350095e9eae@nixpkgs.nixlore.dev>
In-Reply-To: <257166@nixpkgs.nixlore.dev>
References: <257166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257166/commits/c350095e9eaea481349ec1a197cc970cab726281
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things, this way the version
is displayed correctly in package search

(cherry picked from commit 55a4d6be907ba43d79e40da9f7faf27deb4a80ef)
---
 .../networking/instant-messengers/fluffychat/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 09d2af372a28..f58f62a7ae17 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -7,8 +7,8 @@
 }:
 
 flutter.buildFlutterApplication rec {
+  pname = "fluffychat";
   version = "1.12.1";
-  name = "fluffychat";
 
   src = fetchFromGitLab {
     owner = "famedly";
