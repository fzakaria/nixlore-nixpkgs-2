From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/workflows/update-terraform-providers.yml: disable scheduled update
Date: Mon, 12 Sep 2022 12:33:03 +0000
Message-ID: <190929.patch.28ae08983a75@nixpkgs.nixlore.dev>
In-Reply-To: <190929@nixpkgs.nixlore.dev>
References: <190929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190929/commits/28ae08983a750ad1107158f377a9ab8dda4b0260
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try nixpkgs-update with passthru.updateScript
---
 .github/workflows/update-terraform-providers.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index 1ae78a4fb8f8..5a7a23f9c789 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -1,8 +1,8 @@
 name: "Update terraform-providers"
 
 on:
-  schedule:
-    - cron: "14 3 * * 0"
+  #schedule:
+  #  - cron: "14 3 * * 0"
   workflow_dispatch:
 
 permissions:
