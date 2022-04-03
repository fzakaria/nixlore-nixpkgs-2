From: "Adam Joseph" <54836058+a-m-joseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/stdenv/cross-compilation.chapter.md
Date: Sun, 03 Apr 2022 02:36:19 +0000
Message-ID: <166991.patch.7dbe7487b675@nixpkgs.nixlore.dev>
In-Reply-To: <166991@nixpkgs.nixlore.dev>
References: <166991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991/commits/7dbe7487b675d594ede82be4175a44a2bfab8498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
---
 doc/stdenv/cross-compilation.chapter.md | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 9b5abbdc2fa6..3b6e5c34d54d 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -86,17 +86,17 @@ Only nine dependency types matter in practice:
 
 #### Possible dependency types {#possible-dependency-types}
 
-| Dependency type     | Dependency’s host platform | Dependency’s target platform |
-|---------------------|----------------------------|------------------------------|
-| build→ *       | build                      | (none)                       |
-| build→ build   | build                      | build                        |
-| build→ host    | build                      | host                         |
-| build→ target  | build                      | target                       |
-| host→ *        | host                       | (none)                       |
-| host→ host     | host                       | host                         |
-| host→ target   | host                       | target                       |
-| target→ *      | target                     | (none)                       |
-| target→ target | target                     | target                       |
+| Dependency type | Dependency’s host platform | Dependency’s target platform |
+|-----------------|----------------------------|------------------------------|
+| build → *       | build                      | (none)                       |
+| build → build   | build                      | build                        |
+| build → host    | build                      | host                         |
+| build → target  | build                      | target                       |
+| host → *        | host                       | (none)                       |
+| host → host     | host                       | host                         |
+| host → target   | host                       | target                       |
+| target → *      | target                     | (none)                       |
+| target → target | target                     | target                       |
 
 Let's use `g++` as an example to make this table clearer.  `g++` is a C++ compiler written in C.  Suppose we are building `g++` with a `(build, host, target)` platform triple of `(foo, bar, baz)`.  This means we are using a `foo`-machine to build a copy of `g++` which will run on a `bar`-machine and emit binaries for the `baz`-machine.
 
