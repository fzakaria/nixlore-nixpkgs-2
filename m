From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] disable builds globally for manually downloaded packages
Date: Mon, 19 Sep 2022 23:41:46 +0000
Message-ID: <191983.patch.4e404ca665ee@nixpkgs.nixlore.dev>
In-Reply-To: <191983@nixpkgs.nixlore.dev>
References: <191983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191983/commits/4e404ca665eeb36b4d4fde7d78bae344af908dc7
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @PedroHLC
Reviewed-by: @SuperSandro2000
---
 pkgs/build-support/trivial-builders.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index e73cb9c5decb..46d9a04f3601 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -726,6 +726,7 @@ rec {
         _EOF_
         exit 1
       '';
+      meta.hydraPlatforms = [];
     };
 
 
