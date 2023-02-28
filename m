From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] run on pull requests
Date: Tue, 28 Feb 2023 18:25:21 +0000
Message-ID: <218850.patch.62ddc3fc8411@nixpkgs.nixlore.dev>
In-Reply-To: <218850@nixpkgs.nixlore.dev>
References: <218850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218850/commits/62ddc3fc8411945779df800948a437857964ee63
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 8bfb9c1603b7..fb83ef168866 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -4,9 +4,10 @@ permissions: read-all
 
 on:
   # avoids approving first time contributors
-  pull_request_target:
-    branches-ignore:
-      - 'release-**'
+  # pull_request_target:
+  #   branches-ignore:
+  #     - 'release-**'
+  pull_request:
 
 jobs:
   tests:
