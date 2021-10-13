From: "Tiago Dillenburg" <TiagoDillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update aliases.nix
Date: Wed, 13 Oct 2021 13:00:18 +0000
Message-ID: <141497.patch.30377b60b537@nixpkgs.nixlore.dev>
In-Reply-To: <141497@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497/commits/30377b60b5378cac55c0f08d1e817926756b97a2
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix trailing white space on alias
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c9fd8037b1dc..3f65ab668b96 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -853,7 +853,7 @@ mapAliases ({
   solr_8 = solr; # added 2021-01-30
   spectral = neochat; # added 2020-12-27
   sundials_3 = throw "sundials_3 was removed in 2020-02. outdated and no longer needed";
-  sxiv = nsxiv; # added 2021-10-17 
+  sxiv = nsxiv; # added 2021-10-17
 
   # added 2020-02-10
   sourceHanSansPackages = {
