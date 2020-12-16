From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Fix typo
Date: Wed, 16 Dec 2020 20:00:50 +0000
Message-ID: <107057.patch.b1ae7ae2156a@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/b1ae7ae2156acb85bc5a346c72f54b87d74ebc74
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4f761c33355..f098138314bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6155,7 +6155,7 @@ in
 
   nssmdns = callPackage ../tools/networking/nss-mdns { };
 
-  nvimpgaer = callPackage ../tools/misc/nvimpager { };
+  nvimpager = callPackage ../tools/misc/nvimpager { };
 
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
