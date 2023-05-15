From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/46] Merge branch 'master' into plaso
Date: Mon, 15 May 2023 13:31:39 +0000
Message-ID: <232046.patch.d4185c3e25ea@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/d4185c3e25ea1b5ddf180a63db5070064659df20
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5329b2978c3..fcb07f405bd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -643,7 +643,7 @@ self: super: with self; {
   arsenic = callPackage ../development/python-modules/arsenic { };
 
   art = callPackage ../development/python-modules/art { };
-  
+
   artifacts = callPackage ../development/python-modules/artifacts { };
 
   arviz = callPackage ../development/python-modules/arviz { };
