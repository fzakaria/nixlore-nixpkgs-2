From: "Uma Zalakain" <ping@umazalakain.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agda: fix typo in library management documentation
Date: Sun, 24 May 2020 11:21:46 +0000
Message-ID: <88770.patch.c31ae62334fb@nixpkgs.nixlore.dev>
In-Reply-To: <88770@nixpkgs.nixlore.dev>
References: <88770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88770/commits/c31ae62334fba85b75d88e4a79fb0e7d75900b7d
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agda expects a "depend" (not "depends") field in the library description.
---
 doc/languages-frameworks/agda.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 7a5dc767b7c4..8cba6d9faa7d 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -42,7 +42,7 @@ $ agda -l standard-library -i . MyFile.agda
 ```
 name: my-library
 include: .
-depends: standard-library
+depend: standard-library
 ```
 - Create the file `~/.agda/defaults` and add any libraries you want to use by default.
 
