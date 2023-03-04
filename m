From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github: build nixpkgs manual on `lib` changes
Date: Sat, 04 Mar 2023 12:27:48 +0000
Message-ID: <219488.patch.568c84c7dbe7@nixpkgs.nixlore.dev>
In-Reply-To: <219488@nixpkgs.nixlore.dev>
References: <219488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219488/commits/568c84c7dbe738700a261965e886d49646e0d167
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs manual includes documentation for `lib` functions.
---
 .github/workflows/manual-nixpkgs.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
index 599840006524..4f76a0d732c8 100644
--- a/.github/workflows/manual-nixpkgs.yml
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -8,6 +8,7 @@ on:
       - master
     paths:
       - 'doc/**'
+      - 'lib/**'
 
 jobs:
   nixpkgs:
