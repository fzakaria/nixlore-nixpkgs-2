From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] .github/workflows/editorconfig.yml: update to match wait-ofborg action
Date: Thu, 30 Jul 2020 22:38:54 +0000
Message-ID: <94265.patch.3c9bcd43e71f@nixpkgs.nixlore.dev>
In-Reply-To: <94265@nixpkgs.nixlore.dev>
References: <94265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94265/commits/3c9bcd43e71ff9311c566602e7c74d092ddba07a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index c10a0898e1cc..24348f12887a 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -1,4 +1,4 @@
-name: actions
+name: "Checking EditorConfig"
 
 on:
   pull_request:
@@ -6,12 +6,12 @@ on:
       - master
 
 jobs:
-  editorconfig:
+  tests:
     runs-on: ubuntu-latest
     steps:
     - uses: actions/checkout@v2
     - uses: technote-space/get-diff-action@v2.0.2
-    - name: editorconfig check
+    - name: Checking EditorConfig
       env:
         VERSION: "2.1.0"
         OS: "linux"
