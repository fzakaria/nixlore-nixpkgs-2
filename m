From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] rPackages.nullrangesData: mark as broken
Date: Sat, 06 Nov 2021 00:24:33 +0000
Message-ID: <144820.patch.8920d6bce7bf@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/8920d6bce7bfcd951f24bf811758d63672d25c53
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4f0b17a842fb..5fdfe306cbc3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -849,6 +849,7 @@ let
     "muscData"
     "org_Mxanthus_db"
     "scpdata"
+    "nullrangesData"
   ];
 
   otherOverrides = old: new: {
