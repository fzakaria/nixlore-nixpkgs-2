From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Switch to version tag for package revision
Date: Sun, 15 Aug 2021 20:21:11 +0000
Message-ID: <134266.patch.bcb2def465a1@nixpkgs.nixlore.dev>
In-Reply-To: <134266@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266/commits/bcb2def465a16a224452d7be8333fbc54c8f2d53
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ply/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index 44cce6870e97..aa8be5c6611d 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -10,7 +10,7 @@ in stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "iovisor";
     repo = "ply";
-    rev = "899afb0c35ba2191dd7aa21f13bc7fde2655c475";
+    rev = version;
     sha256 = "0mfnfczk6kw6p15nx5l735qmcnb0pkix7ngq0j8nndg7r2fsckah";
   };
 
