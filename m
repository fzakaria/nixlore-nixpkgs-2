From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update .github/workflows/direct-push.yml
Date: Mon, 19 Apr 2021 11:37:34 +0000
Message-ID: <119859.patch.932ffcd08d82@nixpkgs.nixlore.dev>
In-Reply-To: <119859@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859/commits/932ffcd08d82b11a507c3a5d93f950f6036765c2
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 .github/workflows/direct-push.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
index db9da761760f..554cffa3a998 100644
--- a/.github/workflows/direct-push.yml
+++ b/.github/workflows/direct-push.yml
@@ -21,7 +21,7 @@ jobs:
       uses: peter-evans/commit-comment@v1
       with:
         body: |
-          @${{ github.actor }} pushed a commit directly to master/release branch
+          @${{ github.actor }}, you pushed a commit directly to master/release branch
           instead of going through a Pull Request.
 
           That's highly discouraged beyond the few exceptions listed
