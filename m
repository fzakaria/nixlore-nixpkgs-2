From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove comments
Date: Wed, 28 Apr 2021 13:59:45 +0000
Message-ID: <121029.patch.abb56ce9e43b@nixpkgs.nixlore.dev>
In-Reply-To: <121029@nixpkgs.nixlore.dev>
References: <121029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121029/commits/abb56ce9e43b01fd07b54a30226d769881e81dbe
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/backport.yml | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 8db7a68cf3e3..8c59e21a9722 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -12,8 +12,4 @@ jobs:
         uses: sqren/backport-github-action@v1.0.40
         with:
           access_token: ${{ secrets.GITHUB_TOKEN }}
-
-          # Required
-          # Backport PR by adding a label
-          # Example: PRs labeled with "backport-to-staging" will be backported to "staging"
           backport_label_pattern: '^backport-(.*)$'
