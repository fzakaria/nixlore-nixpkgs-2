From: "messemar" <martin-messer@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] doc: checkpointBuild: fix wording
Date: Thu, 07 Apr 2022 09:50:28 +0000
Message-ID: <167670.patch.5ebb78d9522c@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/5ebb78d9522ce232286ae0518a1020b8e099e7e1
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philipp Schuster <phip1611@gmail.com>
---
 doc/build-helpers/special/checkpoint-build.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index 7988656b0bf5..5f01e699b947 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -1,6 +1,6 @@
 # pkgs.checkpointBuildTools  {#sec-checkpoint-build}
 
-`pkgs.checkpointBuildTools` provides a way to build derivations incrementally. It consists of two functions to make checkpoint builds using nix possible.
+`pkgs.checkpointBuildTools` provides a way to build derivations incrementally. It consists of two functions to make checkpoint builds using Nix possible.
 
 For hermeticity, Nix derivations do not allow any state to carry over between builds, making a transparent incremental build within a derivation impossible.
 
