From: "Lucas Eduardo" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] apply suggestions from @ryantm
Date: Sat, 28 Nov 2020 18:02:46 +0000
Message-ID: <105270.patch.f335f6cb9b7d@nixpkgs.nixlore.dev>
In-Reply-To: <105270@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270/commits/f335f6cb9b7d0b0f1db4aa1676964863e192fe91
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GitHub <noreply@github.com>
---
 doc/languages-frameworks/texlive.section.md | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index 562e193a66a4..a5dc8fd8ce70 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -3,8 +3,7 @@
 
 Since release 15.09 there is a new TeX Live packaging that lives entirely under attribute `texlive`.
 
-User's guide
------------------
+## User's guide
 
 - For basic usage just pull `texlive.combined.scheme-basic` for an environment with basic LaTeX support.
 - It typically won't work to use separately installed packages together. Instead, you can build a custom set of packages like this:
@@ -30,7 +29,7 @@ texlive.combine {
 
 - You can list packages e.g. by `nix repl`.
 
-```
+```ShellSession
 $ nix repl
 nix-repl> :l <nixpkgs>
 nix-repl> texlive.collection-[TAB]
@@ -38,8 +37,8 @@ nix-repl> texlive.collection-[TAB]
 
 - Note that the wrapper assumes that the result has a chance to be useful. For example, the core executables should be present, as well as some core data files. The supported way of ensuring this is by including some scheme, for example `scheme-basic`, into the combination.
 
-Custom packages
--------------------
+## Custom packages
+
 You may find that you need to use an external TeX package. A derivation for such package has to provide contents of the "texmf" directory in its output and provide the `tlType` attribute. Here is a (very verbose) example:
 
 ```nix
