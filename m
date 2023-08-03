From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update doc/languages-frameworks/rust.section.md
Date: Thu, 03 Aug 2023 21:51:31 +0000
Message-ID: <247035.patch.8759a962a475@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035/commits/8759a962a4753dd6e20f21696622db73527db5ed
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 0cd8c56baed5..0ba7d900a5e4 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -399,7 +399,7 @@ Some packages may use custom scripts for building/installing, e.g. with a `Makef
 In these cases, it's recommended to override the `buildPhase`/`installPhase`/`checkPhase`.
 Otherwise, some steps may fail because of the modified directory structure of `target/`.
 
-If you want to run targets from a `Makefile`, instead of overriding the phases,
+If you want to run hooks from other build systems, instead of overriding the phases,
 you can set `dontCargoBuild`/`dontCargoInstall`/`dontCargoCheck` to `true` to
 use the [default phases from `stdenv`](#sec-stdenv-phases), which execute make
 targets and can be controlled by various variables in the derivation.
