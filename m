From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] r-ryantm: add first-aid instructions
Date: Wed, 21 Oct 2020 01:23:11 +0000
Message-ID: <101228.patch.95dad21bbe57@nixpkgs.nixlore.dev>
In-Reply-To: <101228@nixpkgs.nixlore.dev>
References: <101228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101228/commits/95dad21bbe57ed6b28fe07c29a4f567cc1df89dd
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/R-RYANTM-HELP.md | 46 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 .github/R-RYANTM-HELP.md

diff --git a/.github/R-RYANTM-HELP.md b/.github/R-RYANTM-HELP.md
new file mode 100644
index 000000000000..c4b1d0cf4e3d
--- /dev/null
+++ b/.github/R-RYANTM-HELP.md
@@ -0,0 +1,46 @@
+# Help! r-ryantm bumped one of my contributions.
+
+_It's a good thing: r-ryantm is a bot that helps keeping [nixpkgs (one of) the most up-to-date repositories](https://repology.org/repositories/graphs)._
+
+
+## Manual Cross-Check
+
+- If you havn't submitted automated tests, yet, please take a moment and follow the bot's instructions on how to test.
+- Once you've tested successfully, please report what you did as a simple
+  [GitHub review](https://docs.github.com/en/free-pro-team@latest/github/collaborating-with-issues-and-pull-requests/reviewing-proposed-changes-in-a-pull-request),
+  similar to the text below.
+
+```markdown
+LGTM.
+
+<!-- say briefly what you checked -->
+
+- [x] built locally on `<my exotic unix>`
+- [x] checked `./bin/<cmd> --help`
+```
+
+## Automated Cross-Check
+
+- In the future, the r-ryantm _might_ gain the capability of auto-merging updates, if tests are available and they pass.
+- So please consider adding automated tests to your packages.
+- Those tests also free you from the need to do the Manual Cross-Check above.
+
+TODO: put examples here for how to add:
+- _The tests defined in passthru.tests , if any, passed_
+- _0 of 0 passed binary check by having a zero exit code._
+- _0 of 0 passed binary check by having the new version present in output._
+
+_Note, that `nixpkgs-update` doesn’t do anything with [`updateWalker`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/upstream-updater/update-walker.txt)._
+
+## Useful GithHub Label Queries
+
+- [Open PRs from r-ryantm](https://github.com/NixOS/nixpkgs/pulls/r-ryantm)
+- [Open PRs NOT from r-ryantm](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+-author%3Ar-ryantm+)
+
+**Merging**
+
+- Maintainers shall merge the PR at their best judgement, i.e. if it is ensured that nothing is broken.
+
+---
+
+<sub>In case this document is outdated, please help us update it with your drive-by contribution. Thanks!</sub>
