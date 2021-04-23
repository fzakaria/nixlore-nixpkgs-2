From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openra-release: 20190314 - 20210321
Date: Fri, 23 Apr 2021 18:26:53 +0000
Message-ID: <120438.patch.17393eead305@nixpkgs.nixlore.dev>
In-Reply-To: <120438@nixpkgs.nixlore.dev>
References: <120438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120438/commits/17393eead305fc76841323d8cc68861b4f52dbf6
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/engines.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openra/engines.nix b/pkgs/games/openra/engines.nix
index 933f8411f75a..87048d464903 100644
--- a/pkgs/games/openra/engines.nix
+++ b/pkgs/games/openra/engines.nix
@@ -22,7 +22,7 @@ let
 
 in {
   release = name: (buildUpstreamOpenRAEngine rec {
-    version = "20190314";
+    version = "20210321";
     rev = "${name}-${version}";
     sha256 = "15pvn5cx3g0nzbrgpsfz8dngad5wkzp5dz25ydzn8bmxafiijvcr";
   } name);
