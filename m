From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/editorconfig.yml: remove branch restriction
Date: Tue, 04 Aug 2020 05:43:56 +0000
Message-ID: <94641.patch.a21597890a11@nixpkgs.nixlore.dev>
In-Reply-To: <94641@nixpkgs.nixlore.dev>
References: <94641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94641/commits/a21597890a1163aaaa8ed0ffed5933aed702a42b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 31b93de7c1cb..21532a0ded6d 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -2,8 +2,6 @@ name: "Checking EditorConfig"
 
 on:
   pull_request:
-    branches:
-      - master
 
 jobs:
   tests:
