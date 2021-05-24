From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] backport action: comment to keep pin in sync
Date: Mon, 24 May 2021 15:57:47 +0000
Message-ID: <124273.patch.b26fc090cb4b@nixpkgs.nixlore.dev>
In-Reply-To: <124273@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273/commits/b26fc090cb4b35c923fc636cbdfd6b7346319587
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/backport.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 9c1ddfadfca4..69da652ba598 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -13,8 +13,10 @@ jobs:
           # required to find all branches
           fetch-depth: 0
       - name: Create backport PRs
+        # should be kept in sync with `version`
         uses: zeebe-io/backport-action@9b8949dcd4295d364b0939f07d0c7593598d26cd
         with:
           github_token: ${{ secrets.GITHUB_TOKEN }}
           github_workspace: ${{ github.workspace }}
+          # should be kept in sync with `uses`
           version: 9b8949dcd4295d364b0939f07d0c7593598d26cd
