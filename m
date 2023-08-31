From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/update-terraform-providers.yml: disable
Date: Thu, 31 Aug 2023 11:49:20 +0000
Message-ID: <252549.patch.3ddec7822c14@nixpkgs.nixlore.dev>
In-Reply-To: <252549@nixpkgs.nixlore.dev>
References: <252549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252549/commits/3ddec7822c14053e126fcdf959893a0c90bc1243
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/update-terraform-providers.yml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index e7767dbffa650..402a201c52d97 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -1,9 +1,9 @@
 name: "Update terraform-providers"
 
 on:
-  schedule:
-    - cron: "0 3 * * *"
-  workflow_dispatch:
+  #schedule:
+  #  - cron: "0 3 * * *"
+  #workflow_dispatch:
 
 permissions:
   contents: read
