From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/reviewing-contributions: Add points about patches
Date: Tue, 27 Jun 2023 14:01:31 +0000
Message-ID: <240136.patch.4920af40fce2@nixpkgs.nixlore.dev>
In-Reply-To: <240136@nixpkgs.nixlore.dev>
References: <240136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240136/commits/4920af40fce2c56ae2c4fd08ad1ff8b6f1dc80b1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A weaker version of https://github.com/NixOS/nixpkgs/pull/186484#issuecomment-1608960696
---
 doc/contributing/reviewing-contributions.chapter.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
index b4caf11f6d4b..7ee37863c204 100644
--- a/doc/contributing/reviewing-contributions.chapter.md
+++ b/doc/contributing/reviewing-contributions.chapter.md
@@ -62,6 +62,8 @@ Sample template for a package update review is provided below.
 - [ ] package build on ARCHITECTURE
 - [ ] executables tested on ARCHITECTURE
 - [ ] all depending packages build
+- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
+- [ ] patches that are remotely available are fetched with `fetchpatch`
 
 ##### Possible improvements
 
@@ -105,6 +107,7 @@ Sample template for a new package review is provided below.
 - [ ] source is fetched using the appropriate function
 - [ ] the list of `phases` is not overridden
 - [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
+- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
 - [ ] patches that are remotely available are fetched with `fetchpatch`
 
 ##### Possible improvements
