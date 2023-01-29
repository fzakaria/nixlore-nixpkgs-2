From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] dxvk: fix pname
Date: Sun, 29 Jan 2023 01:43:33 +0000
Message-ID: <213269.patch.92aa3caf581e@nixpkgs.nixlore.dev>
In-Reply-To: <213269@nixpkgs.nixlore.dev>
References: <213269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213269/commits/92aa3caf581ebc19fc8020a012cad2536a5baa8c
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/dxvk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
index 0e46011e7e10..e553d9b365cb 100644
--- a/pkgs/misc/dxvk/default.nix
+++ b/pkgs/misc/dxvk/default.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation (finalAttrs:
     dxvk64 = if stdenv.isDarwin then pkgsCross.mingwW64.dxvk_1 else pkgsCross.mingwW64.dxvk_2;
   in
   {
-    name = "dxvk";
+    pname = "dxvk";
     inherit (dxvk64) version;
 
     outputs = [ "out" "bin" "lib" ];
