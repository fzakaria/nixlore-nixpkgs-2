From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update doc/languages-frameworks/rust.section.md
Date: Thu, 03 Aug 2023 21:51:32 +0000
Message-ID: <247035.patch.0b55a4f0d4da@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035/commits/0b55a4f0d4daef362dd254eba4dc2e515c3f437c
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 0ba7d900a5e4..3a7166d592ab 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -399,10 +399,9 @@ Some packages may use custom scripts for building/installing, e.g. with a `Makef
 In these cases, it's recommended to override the `buildPhase`/`installPhase`/`checkPhase`.
 Otherwise, some steps may fail because of the modified directory structure of `target/`.
 
-If you want to run hooks from other build systems, instead of overriding the phases,
+If you have to use build system other than cargo, instead of overriding the phases,
 you can set `dontCargoBuild`/`dontCargoInstall`/`dontCargoCheck` to `true` to
-use the [default phases from `stdenv`](#sec-stdenv-phases), which execute make
-targets and can be controlled by various variables in the derivation.
+use the [default phases from `stdenv`](#sec-stdenv-phases).
 
 ### Building a crate with an absent or out-of-date Cargo.lock file {#building-a-crate-with-an-absent-or-out-of-date-cargo.lock-file}
 
