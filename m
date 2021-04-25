From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ethminer: correct license
Date: Sun, 25 Apr 2021 11:12:34 +0000
Message-ID: <120588.patch.3c678b70983f@nixpkgs.nixlore.dev>
In-Reply-To: <120588@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588/commits/3c678b70983fdba53d0e998ed9df527b317721a4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ethminer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
index 08ec9d8a78d3..22278cb9a4d4 100644
--- a/pkgs/tools/misc/ethminer/default.nix
+++ b/pkgs/tools/misc/ethminer/default.nix
@@ -80,7 +80,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://github.com/ethereum-mining/ethminer";
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ nand0p atemu ];
-    license = licenses.gpl2;
+    license = licenses.gpl3Only;
     broken = cudaSupport;
   };
 }
