From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/workflows/merge-staging.yml: change condition to `repository_owner`
Date: Thu, 27 May 2021 00:16:27 +0000
Message-ID: <124559.patch.15b75bd917e2@nixpkgs.nixlore.dev>
In-Reply-To: <124559@nixpkgs.nixlore.dev>
References: <124559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124559/commits/15b75bd917e2cc9610dd15cf5c477d6ef4408c2a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is consistent with the other actions.
---
 .github/workflows/merge-staging.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/merge-staging.yml b/.github/workflows/merge-staging.yml
index f28c2ddfc789..e499630a083b 100644
--- a/.github/workflows/merge-staging.yml
+++ b/.github/workflows/merge-staging.yml
@@ -8,7 +8,7 @@ on:
 
 jobs:
   sync-branch:
-    if: github.repository == 'NixOS/nixpkgs'
+    if: github.repository_owner == 'NixOS'
     runs-on: ubuntu-latest
     steps:
       - uses: actions/checkout@v2
