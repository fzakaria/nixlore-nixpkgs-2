From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/update-terraform-providers.yml: minor fixes
Date: Tue, 04 Jan 2022 08:19:20 +0000
Message-ID: <153452.patch.fc7fb0d52806@nixpkgs.nixlore.dev>
In-Reply-To: <153452@nixpkgs.nixlore.dev>
References: <153452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153452/commits/fc7fb0d52806f6095d2a8bb67fbd92c4d52c1d7a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change ofborg command into a comment
- use WIP label instead of draft so codeowner notification works
---
 .github/workflows/update-terraform-providers.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index 58a08aa111ca..33ebb6f14ac3 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -32,10 +32,10 @@ jobs:
 
             Created by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.
 
-            @ofborg build terraform-full
+            Check that all providers build with `@ofborg build terraform-full`
           branch: terraform-providers-update
           delete-branch: false
-          draft: true
+          labels: "2.status: work-in-progress"
           title: ${{ steps.setup.outputs.title }}
           token: ${{ secrets.GITHUB_TOKEN }}
       - name: comment on failure
