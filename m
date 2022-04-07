From: "messemar" <martin-messer@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] doc: fix typo in checkpoint build section
Date: Thu, 07 Apr 2022 09:50:24 +0000
Message-ID: <167670.patch.f61980dbf91d@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/f61980dbf91d43e969157bc34186f912024f62cf
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Markus Partheymueller <markus.partheymueller@cyberus-technology.de>
---
 doc/build-helpers/special/checkpoint-build.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index b8dc2e99708f..afdf78ebf3c9 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -10,7 +10,7 @@ To build a derivation based on build checkpoints, the following steps needs to b
     * - run prepareCheckpointBuild on the desired derivation
     *   e.G `checkpointArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);`
     * - change something you want in the sources of the package( e.G using source override)
-    *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
+    *   changedVBox = pkgs.virtualbox.overrideAttrs (old: {
     *      src = path/to/vbox/sources;
     *   }
     * - use `mkCheckpointedBuild changedVBox buildOutput`
