From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/misc/megam/default.nix
Date: Mon, 09 Jan 2023 16:28:00 +0000
Message-ID: <209898.patch.a434d9ba82de@nixpkgs.nixlore.dev>
In-Reply-To: <209898@nixpkgs.nixlore.dev>
References: <209898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209898/commits/a434d9ba82dee8a587b224a78af489919a0336c3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/megam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
index 41b156888e15..044f9ae56d05 100644
--- a/pkgs/applications/science/misc/megam/default.nix
+++ b/pkgs/applications/science/misc/megam/default.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation {
     license = "non-commercial";
 
     maintainers = [ ];
-    platforms = lib.platforms.unix; # arbitrary choice
+    platforms = lib.platforms.unix;
   };
 }
