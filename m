From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build(deps): bump technote-space/get-diff-action from v2.0.3 to v3.0.0
Date: Mon, 10 Aug 2020 06:22:04 +0000
Message-ID: <95044.patch.c9cfdcc107e5@nixpkgs.nixlore.dev>
In-Reply-To: <95044@nixpkgs.nixlore.dev>
References: <95044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95044/commits/c9cfdcc107e5455581724606a646b89e26ba2806
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index acdd566695c8..d79ea9a98f21 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -10,7 +10,7 @@ jobs:
     - uses: actions/checkout@v2
       with:
         fetch-depth: 0
-    - uses: technote-space/get-diff-action@v2.0.3
+    - uses: technote-space/get-diff-action@v3.0.0
     - name: Fetch editorconfig-checker
       if: env.GIT_DIFF
       env:
