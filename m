From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp4nix: build on darwin
Date: Wed, 03 May 2023 14:29:39 +0000
Message-ID: <229685.patch.fbd45c0bfd53@nixpkgs.nixlore.dev>
In-Reply-To: <229685@nixpkgs.nixlore.dev>
References: <229685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229685/commits/fbd45c0bfd530960ba9a2f71d0f928bfc7124805
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wp4nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
index 8460cb7d94e2..61ea2c802d33 100644
--- a/pkgs/development/tools/wp4nix/default.nix
+++ b/pkgs/development/tools/wp4nix/default.nix
@@ -34,7 +34,7 @@ buildGoModule rec {
     homepage = "https://git.helsinki.tools/helsinki-systems/wp4nix";
     license = licenses.mit;
     maintainers = with maintainers; [ onny ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
 
