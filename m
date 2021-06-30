From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/periodic-merge-*: Tiny improvements
Date: Wed, 30 Jun 2021 22:46:39 +0000
Message-ID: <128828.patch.4acf281f00ac@nixpkgs.nixlore.dev>
In-Reply-To: <128828@nixpkgs.nixlore.dev>
References: <128828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128828/commits/4acf281f00accf0533a78eff7f2f876aff1195b2
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/periodic-merge-24h.yml | 4 ++--
 .github/workflows/periodic-merge-6h.yml  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 3ad8f5cf5bea..adc8fa1e3ea4 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -5,14 +5,14 @@
 #  * and make sure that all major rebuilds happen before the staging
 #    branch get’s merged back into its base branch.
 
-name: "Periodic Merges"
+name: "Periodic Merges (24h)"
 
 
 on:
   schedule:
     # * is a special character in YAML so you have to quote this string
     # Merge every 6 hours
-    - cron:  '0 */24 * * *'
+    - cron:  '0 0 * * *'
 
 jobs:
   periodic-merge:
diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
index bbf62cb5dbcc..8ec4da1d8773 100644
--- a/.github/workflows/periodic-merge-6h.yml
+++ b/.github/workflows/periodic-merge-6h.yml
@@ -5,7 +5,7 @@
 #  * and make sure that all major rebuilds happen before the staging
 #    branch get’s merged back into its base branch.
 
-name: "Periodic Merges"
+name: "Periodic Merges (6h)"
 
 
 on:
