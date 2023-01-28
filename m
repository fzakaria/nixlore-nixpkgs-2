From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid-mencia@inserm.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: 1.7.1 -> 1.7.2
Date: Sat, 28 Jan 2023 12:49:10 +0000
Message-ID: <213151.patch.1272286441f0@nixpkgs.nixlore.dev>
In-Reply-To: <213151@nixpkgs.nixlore.dev>
References: <213151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213151/commits/1272286441f0f1e8570be015cbd9823bd361e354
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 96c36bad6f7b..173cd93f34d5 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -269,8 +269,8 @@ rec {
   };
 
   crystal_1_7 = generic {
-    version = "1.7.1";
-    sha256 = "sha256-PaeqqY+rSxntzz+30mJnjxzj2Xgu/BNkolw3Y30aZgk=";
+    version = "1.7.2";
+    sha256 = "sha256-Bwd9Gmtwa/0oLhps3fc8GqBlB4o31LCR1Sf98Pz4i90=";
     binary = binaryCrystal_1_2;
   };
 
