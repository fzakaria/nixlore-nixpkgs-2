From: "Aroun" <login@b-vo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] remove excess text
Date: Sat, 01 Apr 2023 05:00:39 +0000
Message-ID: <224169.patch.cf570b67cb25@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/cf570b67cb25ab019eb8f10be2493af0d6d03cb0
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/logic/anylogic/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index 71c98759edec..6a1e8d349d49 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -37,7 +37,6 @@ in
       rm anylogic_extracted.tgz
       cd ./anylogic
       pwd
-      printf "directory and ready to run.\n\n"
       chmod -R a+wr plugins/com.anylogic.examples_*
       cd ..
       mkdir -p $out/opt
