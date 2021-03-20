From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update doc/stdenv/stdenv.chapter.md
Date: Sat, 20 Mar 2021 01:28:22 +0000
Message-ID: <117001.patch.71d5b5b35229@nixpkgs.nixlore.dev>
In-Reply-To: <117001@nixpkgs.nixlore.dev>
References: <117001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117001/commits/71d5b5b3522925bf7848b01d5ee3a7c638e3c69f
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index a9be178f90cc..6a1597263e65 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -122,7 +122,7 @@ But even if one is not cross compiling, the platforms imply whether a dependency
 
 The extension of `PATH` is accomplished by simply adding `dep/bin`, if present. Understandibly, this is only done for dependencies who actually also run ("host") on the new derivation's build platform.
 
-While Nix perfectly manages transitive dependencies, a _propagated_ depdency is one that (forward-)inserts itself into transitive downstream packages as _direct_ dependency. Therefore eventual downstream's setup-hooks and tooling also affect it. It is important to note, that propagated dependencies, since they are "fast-forwarded" to the downstream derviation, a _cross_ dependency might actually end up as a _native_ dependency.
+While Nix perfectly manages transitive dependencies, a _propagated_ depdency is one that (forward-)inserts itself into transitive downstream packages as _direct_ dependency. Therefore eventual downstream's setup-hooks and tooling also affect it. It is important to note for propagated dependencies, since they are "fast-forwarded" to the downstream derviation, that a _cross_ dependency might actually end up as a _native_ dependency.
 
 In order to propagate/flatten a dependency graph of _propagated_ dependencies, we describe their platform-offset to their immediate depending propagated dependency by assigning two integers `h` (host-offset) & `t` (target-offset). We then traverse propagated inputs and fold their offsets as follows:
 
