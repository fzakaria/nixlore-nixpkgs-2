From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/reviewing-contributions: Remove wrong fetchpatch detail
Date: Tue, 27 Jun 2023 14:01:32 +0000
Message-ID: <240136.patch.a0a4354a13f7@nixpkgs.nixlore.dev>
In-Reply-To: <240136@nixpkgs.nixlore.dev>
References: <240136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240136/commits/a0a4354a13f7c25bad03173ffa528d220dec5a63
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may have to be fetchpatch, fetchpatch2, or fetchurl. We should link somewhere, but we don't have a link target yet, so until then, remove the inaccurate info.

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 doc/contributing/reviewing-contributions.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
index 7ee37863c204..10c72fe3d13e 100644
--- a/doc/contributing/reviewing-contributions.chapter.md
+++ b/doc/contributing/reviewing-contributions.chapter.md
@@ -63,7 +63,7 @@ Sample template for a package update review is provided below.
 - [ ] executables tested on ARCHITECTURE
 - [ ] all depending packages build
 - [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
-- [ ] patches that are remotely available are fetched with `fetchpatch`
+- [ ] patches that are remotely available are fetched rather than vendored
 
 ##### Possible improvements
 
@@ -108,7 +108,7 @@ Sample template for a new package review is provided below.
 - [ ] the list of `phases` is not overridden
 - [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
 - [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
-- [ ] patches that are remotely available are fetched with `fetchpatch`
+- [ ] patches that are remotely available are fetched rather than vendored
 
 ##### Possible improvements
 
