From: "the-furry-hubofeverything" <53921912+the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] blender: add hubble as maintainer
Date: Thu, 28 Sep 2023 06:57:07 +0000
Message-ID: <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780/commits/ca777ffc27f7039b1a44757bcba6ccdcd8b9ee44
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
index e7f46852a9ca..c0d218ea66d8 100644
--- a/pkgs/applications/misc/blender/generic.nix
+++ b/pkgs/applications/misc/blender/generic.nix
@@ -287,7 +287,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ gpl2Plus ] ++ optional cudaSupport unfree;
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
     broken = stdenv.isDarwin;
-    maintainers = with maintainers; [ goibhniu veprbl ];
+    maintainers = with maintainers; [ goibhniu veprbl hubble ];
     mainProgram = "blender";
   };
 })
