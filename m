From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove changlinli from rstudio maintainers list
Date: Thu, 07 Oct 2021 08:43:52 +0000
Message-ID: <140844.patch.81fa0babbacd@nixpkgs.nixlore.dev>
In-Reply-To: <140844@nixpkgs.nixlore.dev>
References: <140844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140844/commits/81fa0babbacd5070166e882af40772d33eab5cbe
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the bandwidth to maintain the rstudio package
---
 pkgs/applications/editors/rstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index da7047b90254..56c33621390f 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -135,7 +135,7 @@ mkDerivation rec {
     { description = "Set of integrated tools for the R language";
       homepage = "https://www.rstudio.com/";
       license = licenses.agpl3;
-      maintainers = with maintainers; [ changlinli ciil ];
+      maintainers = with maintainers; [ ciil ];
       platforms = platforms.linux;
     };
 }
