From: "Jake Gillberg" <jake.gillberg@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bump bioc in generate-r-packages
Date: Wed, 05 May 2021 17:00:14 +0000
Message-ID: <121819.patch.758b17a0f50f@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819/commits/758b17a0f50f1a4dd5ab762080f119a09f9d0b51
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generate-r-packages.R | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
index 510eccd3f40a..da9e0970b0f4 100755
--- a/pkgs/development/r-modules/generate-r-packages.R
+++ b/pkgs/development/r-modules/generate-r-packages.R
@@ -3,7 +3,7 @@ library(data.table)
 library(parallel)
 cl <- makeCluster(10)
 
-biocVersion <- 3.11
+biocVersion <- 3.12
 snapshotDate <- Sys.Date()-1
 
 mirrorUrls <- list( bioc=paste0("http://bioconductor.statistik.tu-dortmund.de/packages/", biocVersion, "/bioc/src/contrib/")
