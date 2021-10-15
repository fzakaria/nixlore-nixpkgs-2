From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] scribus: mark as broken
Date: Fri, 15 Oct 2021 19:20:41 +0000
Message-ID: <141794.patch.a8298f7e2d59@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794/commits/a8298f7e2d592aee5e47ee326fae00b83029aee9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/scribus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
index a6427d0f890b..8eb176954587 100644
--- a/pkgs/applications/office/scribus/default.nix
+++ b/pkgs/applications/office/scribus/default.nix
@@ -43,6 +43,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
+    broken = true; # 2021-10-19
     maintainers = [ lib.maintainers.marcweber ];
     platforms = lib.platforms.linux;
     description = "Desktop Publishing (DTP) and Layout program for Linux";
