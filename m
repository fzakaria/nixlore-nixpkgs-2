From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update rebase-fork.yml
Date: Tue, 26 Oct 2021 13:53:33 +0000
Message-ID: <143018.patch.fa6b2d28f53b@nixpkgs.nixlore.dev>
In-Reply-To: <143018@nixpkgs.nixlore.dev>
References: <143018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143018/commits/fa6b2d28f53b1bab25626cbf16b043c19d97e864
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/rebase-fork.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/rebase-fork.yml b/.github/workflows/rebase-fork.yml
index 62f883b6a8ed..7053ee87b148 100644
--- a/.github/workflows/rebase-fork.yml
+++ b/.github/workflows/rebase-fork.yml
@@ -11,7 +11,7 @@ jobs:
     steps:
       - uses: actions/checkout@v2
         with:
-          token: ${{ secrets.GITHUB_TOKEN }}
+          token: ${{ secrets.ACTIONS_TOKEN }}
           fetch-depth: 0 # otherwise, you will fail to push refs to dest repo
       - name: Git rebase
         run: |
