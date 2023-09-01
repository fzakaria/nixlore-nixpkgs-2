From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/update-terraform-providers.yml: re-enable workflow_dispatch
Date: Fri, 01 Sep 2023 02:34:08 +0000
Message-ID: <252674.patch.ed9384315f3f@nixpkgs.nixlore.dev>
In-Reply-To: <252674@nixpkgs.nixlore.dev>
References: <252674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252674/commits/ed9384315f3fb3fb1f07127e59b2cb56fe9c0030
X-GitHub-Login: zowoq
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
