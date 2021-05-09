From: "maralorn" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] maintainers/scripts/haskell/hydra-report.hs: Fix typo
Date: Sun, 09 May 2021 01:42:57 +0000
Message-ID: <122286.patch.086180140d8b@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286/commits/086180140d8b67114a8698a3a361608c0e61fede
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dennis Gosnell <cdep.illabout@gmail.com>
---
 maintainers/scripts/haskell/hydra-report.hs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
index 7e90bbc55882..ae14ae353352 100755
--- a/maintainers/scripts/haskell/hydra-report.hs
+++ b/maintainers/scripts/haskell/hydra-report.hs
@@ -128,7 +128,7 @@ getBuildReports = runReq defaultHttpConfig do
       now <- getCurrentTime
       encodeFile fileName (eval, now, buildReports)
   where
-   myReq query option = responseBody <$> req GET query NoReqBody jsonResponse (header "User-Agent" "hydra-report.hs/v1 (nixkpgs;maintainers/scripts/haskell)" <> option)
+   myReq query option = responseBody <$> req GET query NoReqBody jsonResponse (header "User-Agent" "hydra-report.hs/v1 (nixpkgs;maintainers/scripts/haskell)" <> option)
 
 hydraEvalCommand :: FilePath
 hydraEvalCommand = "hydra-eval-jobs"
