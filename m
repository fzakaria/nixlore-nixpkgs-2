From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ibis-framework: use a specific rev for testing-data
Date: Thu, 20 Jan 2022 11:06:24 +0000
Message-ID: <155850.patch.01665b3dd555@nixpkgs.nixlore.dev>
In-Reply-To: <155850@nixpkgs.nixlore.dev>
References: <155850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155850/commits/01665b3dd555f8e16dba7705f32f098d1bb58ce0
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index fa3ba5e99413..838071b4d032 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -40,7 +40,7 @@ let
   ibisTestingData = fetchFromGitHub {
     owner = "ibis-project";
     repo = "testing-data";
-    rev = "master";
+    rev = "743201a35c6b968cf55b054f9d28949ea15d1f0a";
     sha256 = "sha256-xuSE6wHP3aF8lnEE2SuFbTRBu49ecRmc1F3HPcszptI=";
   };
 in
