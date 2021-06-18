From: "Ebrahim" <30749142+DearRude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/data/fonts/vazir-code-font/default.nix
Date: Fri, 18 Jun 2021 00:10:51 +0000
Message-ID: <127276.patch.8e22d687292f@nixpkgs.nixlore.dev>
In-Reply-To: <127276@nixpkgs.nixlore.dev>
References: <127276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127276/commits/8e22d687292f7747410ae2a7eade590ba963e818
X-GitHub-Login: DearRude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/fonts/vazir-code-font/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/vazir-code-font/default.nix b/pkgs/data/fonts/vazir-code-font/default.nix
index d1a3e9b2159b..6702fd1b0220 100644
--- a/pkgs/data/fonts/vazir-code-font/default.nix
+++ b/pkgs/data/fonts/vazir-code-font/default.nix
@@ -18,8 +18,7 @@ in fetchFromGitHub {
 
   meta = with lib; {
     homepage = "https://github.com/rastikerdar/vazir-code-font";
-    description =
-      "A Persian (farsi) Monospaced Font for coding - فونت (قلم) فارسی وزیرکد برای کد نویسی ";
+    description = "A Persian (farsi) Monospaced Font for coding";
     license = licenses.publicDomain;
     platforms = platforms.all;
     maintainers = [ maintainers.dearrude ];
