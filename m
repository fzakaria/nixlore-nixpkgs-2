From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] fixup: editorconfig
Date: Sat, 20 Mar 2021 01:28:25 +0000
Message-ID: <117001.patch.39648017c269@nixpkgs.nixlore.dev>
In-Reply-To: <117001@nixpkgs.nixlore.dev>
References: <117001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117001/commits/39648017c2695ef486dd59cd8a8995108b4e66f1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 6cd9489398d5..d57ffe86eaba 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -116,13 +116,13 @@ On Linux, `stdenv` also includes the `patchelf` utility.
 
 ## Specifying dependencies {#ssec-stdenv-dependencies}
 
-While _derivations_ collect their dependencies by references to store paths of other _derivations_, `mkDerivation`, furthermore deals with _package_ depdencies along four axes: build, host & target platform and wether they are propagated. Details can be found in <xref linkend="chap-cross" />, but, for quick reminder, 
-- the machine you are building on is _build_, 
-- the machine that you are building for _host_, 
-- and the machine that the compiler will produce code for _target_. 
+While _derivations_ collect their dependencies by references to store paths of other _derivations_, `mkDerivation`, furthermore deals with _package_ depdencies along four axes: build, host & target platform and wether they are propagated. Details can be found in <xref linkend="chap-cross" />, but, for quick reminder,
+- the machine you are building on is _build_,
+- the machine that you are building for _host_,
+- and the machine that the compiler will produce code for _target_.
 
 Accordingly:
-- If build, host, and target are all the same, this is called a _native_. 
+- If build, host, and target are all the same, this is called a _native_.
 - If build and host are the same but target is different, this is called a _cross_.
 - If host and target are the same, but build is different, you are using a _cross-compiler_ to build a _native_ for a different system, a _cross-built native_, because target is the machine that the compiler will produce code for, while running on build.
 
