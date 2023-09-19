From: "Jeremy" <jtbx@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dub: add jtbx to meta.maintainers
Date: Tue, 19 Sep 2023 18:46:11 +0000
Message-ID: <256166.patch.324c2ef38419@nixpkgs.nixlore.dev>
In-Reply-To: <256166@nixpkgs.nixlore.dev>
References: <256166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256166/commits/324c2ef38419c034899d0fe4cf093db84aa4e7dd
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/dub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
index cf97a6140d4b..8c9261628bfe 100644
--- a/pkgs/development/tools/build-managers/dub/default.nix
+++ b/pkgs/development/tools/build-managers/dub/default.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation rec {
     description = "Package and build manager for D applications and libraries";
     homepage = "https://code.dlang.org/";
     license = licenses.mit;
-    maintainers = with maintainers; [ ThomasMader ];
+    maintainers = with maintainers; [ ThomasMader jtbx ];
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 }
