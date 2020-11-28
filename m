From: "Lucas Eduardo" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] add anchors for subtopics as said by @jtojnar
Date: Sat, 28 Nov 2020 18:02:48 +0000
Message-ID: <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
In-Reply-To: <105270@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270/commits/52bac64c890a201e6a165db7fa41ecd420b42d6a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GitHub <noreply@github.com>
---
 doc/languages-frameworks/texlive.section.md | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index 265590989860..9584c56bb52f 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -3,7 +3,7 @@
 
 Since release 15.09 there is a new TeX Live packaging that lives entirely under attribute `texlive`.
 
-## User's guide
+## User's guide {#sec-language-texlive-user-guide}
 
 - For basic usage just pull `texlive.combined.scheme-basic` for an environment with basic LaTeX support.
 - It typically won't work to use separately installed packages together. Instead, you can build a custom set of packages like this:
@@ -37,7 +37,8 @@ Since release 15.09 there is a new TeX Live packaging that lives entirely under
 
 - Note that the wrapper assumes that the result has a chance to be useful. For example, the core executables should be present, as well as some core data files. The supported way of ensuring this is by including some scheme, for example `scheme-basic`, into the combination.
 
-## Custom packages
+## Custom packages {#sec-language-texlive-custom-packages}
+
 
 You may find that you need to use an external TeX package. A derivation for such package has to provide contents of the "texmf" directory in its output and provide the `tlType` attribute. Here is a (very verbose) example:
 
