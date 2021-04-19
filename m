From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update .github/workflows/direct-push.yml
Date: Mon, 19 Apr 2021 11:37:35 +0000
Message-ID: <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
In-Reply-To: <119859@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859/commits/436161a2b83cf747af18389d0f0520488b449c4c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 .github/workflows/direct-push.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
index 554cffa3a998..6177004295ff 100644
--- a/.github/workflows/direct-push.yml
+++ b/.github/workflows/direct-push.yml
@@ -7,6 +7,7 @@ on:
 jobs:
   build:
     runs-on: ubuntu-latest
+    if: github.repository_owner == 'NixOS'
     env:
       GITHUB_SHA: ${{ github.sha }}
       GITHUB_REPOSITORY: ${{ github.repository }}
@@ -25,4 +26,4 @@ jobs:
           instead of going through a Pull Request.
 
           That's highly discouraged beyond the few exceptions listed
-          on https://github.com/NixOS/nixpkgs/issues/118661.
+          on https://github.com/NixOS/nixpkgs/issues/118661
