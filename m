From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/misc/atuin/default.nix
Date: Sat, 04 Dec 2021 02:36:52 +0000
Message-ID: <148544.patch.7e642ca14789@nixpkgs.nixlore.dev>
In-Reply-To: <148544@nixpkgs.nixlore.dev>
References: <148544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148544/commits/7e642ca14789c77aa0256a76c57926f8e784b00f
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/atuin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
index 068a33f4d74b..ae7a17e721cd 100644
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/ellie/atuin";
     license = licenses.mit;
     maintainers = [ maintainers.onsails ];
-    broken = stdenv.isDarwin && stdenv.isAarch64
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
