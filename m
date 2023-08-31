From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] .github/workflows/update-terraform-providers.yml: re-enable workflow_dispatch
Date: Thu, 31 Aug 2023 21:02:23 +0000
Message-ID: <252638.patch.d36eb5d112a9@nixpkgs.nixlore.dev>
In-Reply-To: <252638@nixpkgs.nixlore.dev>
References: <252638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252638/commits/d36eb5d112a9d1c96b56f55b6499ddefe0533e11
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/update-terraform-providers.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index 402a201c52d97..e843b1404df59 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -3,7 +3,7 @@ name: "Update terraform-providers"
 on:
   #schedule:
   #  - cron: "0 3 * * *"
-  #workflow_dispatch:
+  workflow_dispatch:
 
 permissions:
   contents: read
