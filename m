From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/perl-packages.nix
Date: Sat, 23 Oct 2021 07:42:33 +0000
Message-ID: <142642.patch.67c0bab53b03@nixpkgs.nixlore.dev>
In-Reply-To: <142642@nixpkgs.nixlore.dev>
References: <142642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142642/commits/67c0bab53b035cd9bb8cc04558769008e4a5042e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Zak B. Elep <zakame@zakame.net>
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 09a381f62ff9..09610a4c5efb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24513,7 +24513,7 @@ let
       sha256 = "1cjpghw7cnackw20lbd7yzm222kz5bnrwz52f8ay24d1f4pwrnxf";
     };
     patches = [
-      # Pull unstream fix for parallel build failure
+      # Pull upstream fix for parallel build failure
       (fetchpatch {
         url = "https://github.com/stapelberg/X11-XCB/commit/813608dacdae1ae35c9eb0f171a958617e014520.patch";
         sha256 = "017f5r4fyryhzgp99lw3csrl21r27hmqv483vp9fdz9xkvrmh743";
