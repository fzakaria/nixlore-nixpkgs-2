From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/workflows/editorconfig.yml: full fetch
Date: Mon, 03 Aug 2020 07:18:01 +0000
Message-ID: <94593.patch.e6b686daeaed@nixpkgs.nixlore.dev>
In-Reply-To: <94593@nixpkgs.nixlore.dev>
References: <94593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94593/commits/e6b686daeaed52c8f1922a02098a8c8cc48dafd3
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index aeb6c65457cb..86b89a3f558f 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -10,6 +10,8 @@ jobs:
     runs-on: ubuntu-latest
     steps:
     - uses: actions/checkout@v2
+      with:
+        fetch-depth: 0
     - uses: technote-space/get-diff-action@v2.0.3
     - name: Checking EditorConfig
       env:
