From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Clarify specific GPL license
Date: Sun, 15 Aug 2021 20:21:13 +0000
Message-ID: <134266.patch.cebb66308668@nixpkgs.nixlore.dev>
In-Reply-To: <134266@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266/commits/cebb66308668299b89f897e38ea469d31f271e31
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ply/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index a85c3c87cb80..0456efff1902 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -34,7 +34,7 @@ in stdenv.mkDerivation {
   meta = with lib; {
     description = "Dynamic tracing in Linux";
     homepage = "https://wkz.github.io/ply/";
-    license = [ licenses.gpl2 ];
+    license = [ licenses.gpl2Only ];
     maintainers = with maintainers; [ mic92 mbbx6spp ];
     broken = lib.versionOlder kernel.version "4.0";
   };
