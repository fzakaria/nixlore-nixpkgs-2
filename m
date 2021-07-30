From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] Fixed callPackages typo in nordvpn
Date: Fri, 30 Jul 2021 15:25:52 +0000
Message-ID: <132082.patch.ad37ec6278eb@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/ad37ec6278eb53b6a33eedd6f22890836e480f86
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08b4719ce900..f337e2f9428b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7749,7 +7749,7 @@ in
     stdenv = clangStdenv;
   };
 
-  nordvpn = callPackages ../tools/networking/nordvpn { };
+  nordvpn = callPackage ../tools/networking/nordvpn { };
 
   oq = callPackage ../development/tools/oq { };
 
