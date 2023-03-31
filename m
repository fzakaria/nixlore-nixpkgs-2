From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows: check NixOS/Nixpkgs manual builds for PRs to stable
Date: Fri, 31 Mar 2023 23:58:49 +0000
Message-ID: <224148.patch.ad5120f9040f@nixpkgs.nixlore.dev>
In-Reply-To: <224148@nixpkgs.nixlore.dev>
References: <224148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224148/commits/ad5120f9040fc727523fe2ffa22032c348ef90f7
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/manual-nixos.yml   | 1 +
 .github/workflows/manual-nixpkgs.yml | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
index 85c7ac2d6929..6a7e4922b95f 100644
--- a/.github/workflows/manual-nixos.yml
+++ b/.github/workflows/manual-nixos.yml
@@ -6,6 +6,7 @@ on:
   pull_request_target:
     branches:
       - master
+      - 'release-*'
     paths:
       - 'nixos/**'
 
diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
index 4f76a0d732c8..4f799e883a7c 100644
--- a/.github/workflows/manual-nixpkgs.yml
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -6,6 +6,7 @@ on:
   pull_request_target:
     branches:
       - master
+      - 'release-*'
     paths:
       - 'doc/**'
       - 'lib/**'
