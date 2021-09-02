From: "Akshat" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove a mention of #node.section.md
Date: Thu, 02 Sep 2021 23:55:59 +0000
Message-ID: <136524.patch.3cf8f8c93d67@nixpkgs.nixlore.dev>
In-Reply-To: <136524@nixpkgs.nixlore.dev>
References: <136524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136524/commits/3cf8f8c93d674dc4b84da5ebcffb7dd9bdba94c1
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node.section.md has been removed so this commit removes the reference of it inside javascript.section.md
---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index c75bc235424f..bf5742d6855e 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -2,7 +2,7 @@
 
 ## Introduction {#javascript-introduction}
 
-This contains instructions on how to package javascript applications. For instructions on how to add a cli package from npm please consult the #node.js section
+This contains instructions on how to package javascript applications.
 
 The various tools available will be listed in the [tools-overview](#javascript-tools-overview). Some general principles for packaging will follow. Finally some tool specific instructions will be given.
 
