From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crawl: 0.27.1 -> 0.28.0
Date: Fri, 04 Feb 2022 16:59:44 +0000
Message-ID: <158142.patch.397c4a2258b1@nixpkgs.nixlore.dev>
In-Reply-To: <158142@nixpkgs.nixlore.dev>
References: <158142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158142/commits/397c4a2258b1d6dc687c06494e646cf2542ac038
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/crawl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index e5eea7ece628..fe570f02e5a9 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "crawl${lib.optionalString tileMode "-tiles"}";
-  version = "0.27.1";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "crawl";
     repo = "crawl";
     rev = version;
-    sha256 = "sha256-fyI7OIzhYXNTjIgJLqApyPMmiG3iof1b5XuGudNanos=";
+    sha256 = "1l47ds4b7a7ahj8qd262w89xm7ck1238ycm9mmn0l3wd1zg08ld5";
   };
 
   # Patch hard-coded paths and remove force library builds
