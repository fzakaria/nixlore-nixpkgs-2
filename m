From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: fix meta.maintainers
Date: Tue, 28 Jun 2022 22:48:13 +0000
Message-ID: <179496.patch.5dc633e7d089@nixpkgs.nixlore.dev>
In-Reply-To: <179496@nixpkgs.nixlore.dev>
References: <179496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179496/commits/5dc633e7d089154f5d3b3dc2990679b617be1219
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 17889f3214fe..3e7197f543d2 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -176,7 +176,7 @@ in stdenv.mkDerivation rec {
       binaryBytecode  # deps
     ];
     license = licenses.asl20;
-    maintainers = [ "roblabla" ];
+    maintainers = with maintainers; [ roblabla ];
   };
 
 }
