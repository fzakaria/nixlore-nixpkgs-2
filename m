From: "Yevhen Shymotiuk" <yevhenshymotiuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/python: remove 3.6 from the list of cpython versions
Date: Tue, 28 Dec 2021 05:29:05 +0000
Message-ID: <152419.patch.49b142f910c4@nixpkgs.nixlore.dev>
In-Reply-To: <152419@nixpkgs.nixlore.dev>
References: <152419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152419/commits/49b142f910c4a4e288a221b83484762b566ca5e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08d3a002db12c89ef2e673ef23601b7583a54a7a)
---
 doc/languages-frameworks/python.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 53466921887c..7f955459917f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -764,7 +764,7 @@ and in this case the `python38` interpreter is automatically used.
 
 ### Interpreters {#interpreters}
 
-Versions 2.7, 3.6, 3.7, 3.8 and 3.9 of the CPython interpreter are available as
+Versions 2.7, 3.7, 3.8 and 3.9 of the CPython interpreter are available as
 respectively `python27`, `python37`, `python38` and `python39`. The
 aliases `python2` and `python3` correspond to respectively `python27` and
 `python39`. The attribute `python` maps to `python2`. The PyPy interpreters
