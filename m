From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: fix typos in pythonRelaxDepsHook
Date: Sun, 29 May 2022 12:51:13 +0000
Message-ID: <175288.patch.2abfe3f700f4@nixpkgs.nixlore.dev>
In-Reply-To: <175288@nixpkgs.nixlore.dev>
References: <175288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175288/commits/2abfe3f700f400f9eee5d0e29bbcf981ac79ff4c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Girol <symphorien@users.noreply.github.com>
---
 doc/languages-frameworks/python.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 51c4d26dbc57..3211ae616a1c 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -665,8 +665,8 @@ present packages (e.g. `setuptools`)
 
 #### Using pythonRelaxDepsHook {#using-pythonrelaxdepshook}
 
-It is common for upstream to specifies a range of versions for its package
-dependencies. This makes sense, since it ensures that the package will be build
+It is common for upstream to specify a range of versions for its package
+dependencies. This makes sense, since it ensures that the package will be built
 with a subset of packages that is well tested. However, this commonly causes
 issues when packaging in Nixpkgs, because the dependencies that this package
 may need are too new or old for the package to build correctly. We also cannot
