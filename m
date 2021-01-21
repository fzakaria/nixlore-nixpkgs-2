From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bug_report.md: comment everything for quick report
Date: Thu, 21 Jan 2021 19:55:38 +0000
Message-ID: <110388.patch.2cd8dc60c5e7@nixpkgs.nixlore.dev>
In-Reply-To: <110388@nixpkgs.nixlore.dev>
References: <110388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110388/commits/2cd8dc60c5e71ab0a6c5c55cf2b4b73da6d0de5e
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/bug_report.md | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/.github/ISSUE_TEMPLATE/bug_report.md b/.github/ISSUE_TEMPLATE/bug_report.md
index 4d3c8888f3a2..0a6cd2131d04 100644
--- a/.github/ISSUE_TEMPLATE/bug_report.md
+++ b/.github/ISSUE_TEMPLATE/bug_report.md
@@ -8,22 +8,32 @@ assignees: ''
 ---
 
 **Describe the bug**
+<!--
 A clear and concise description of what the bug is.
+-->
 
 **To Reproduce**
+<!--
 Steps to reproduce the behavior:
+-->
 1. ...
 2. ...
 3. ...
 
 **Expected behavior**
+<!--
 A clear and concise description of what you expected to happen.
+-->
 
 **Screenshots**
+<!--
 If applicable, add screenshots to help explain your problem.
+-->
 
 **Additional context**
+<!--
 Add any other context about the problem here.
+-->
 
 **Notify maintainers**
 <!--
@@ -32,7 +42,9 @@ If in doubt, check `git blame` for whoever last touched something.
 -->
 
 **Metadata**
+<!--
 Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
+-->
 
 Maintainer information:
 ```yaml
