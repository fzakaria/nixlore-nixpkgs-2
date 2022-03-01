From: "Vika Shleina" <vika@fireburn.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer-list.nix: replace vikanezrimaya's github username
Date: Tue, 01 Mar 2022 04:58:03 +0000
Message-ID: <162310.patch.df9ec311753f@nixpkgs.nixlore.dev>
In-Reply-To: <162310@nixpkgs.nixlore.dev>
References: <162310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162310/commits/df9ec311753ffeedfd42401577a23d804f28b2ca
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my github username for consistency over all of the online
services I use.
---
 maintainers/maintainer-list.nix  | 4 ++--
 pkgs/tools/system/lr/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6ec7d705ef2e..467ddf1dfa74 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12810,9 +12810,9 @@
     githubId = 5837359;
     name = "Adrian Pistol";
   };
-  vika_nezrimaya = {
+  vikanezrimaya = {
     email = "vika@fireburn.ru";
-    github = "kisik21";
+    github = "vikanezrimaya";
     githubId = 7953163;
     name = "Vika Shleina";
     keys = [{
diff --git a/pkgs/tools/system/lr/default.nix b/pkgs/tools/system/lr/default.nix
index 43d37569ba31..2bb49bf9803d 100644
--- a/pkgs/tools/system/lr/default.nix
+++ b/pkgs/tools/system/lr/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     description = "List files recursively";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ vika_nezrimaya ];
+    maintainers = with maintainers; [ vikanezrimaya ];
   };
 }
