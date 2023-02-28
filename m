From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] run on pull_request
Date: Tue, 28 Feb 2023 18:52:17 +0000
Message-ID: <218853.patch.f01cabcbbd74@nixpkgs.nixlore.dev>
In-Reply-To: <218853@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853/commits/f01cabcbbd74f77361c0aab7fc15c49c1334a262
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 8694122ca734..4709081fd02b 100644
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
