From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! .github/ISSUE_TEMPLATE: Improvements
Date: Sun, 04 Dec 2022 11:29:11 +0000
Message-ID: <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
In-Reply-To: <204460@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460/commits/483c606a948ee5e6123a3f400e6140caf5006d06
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../out_of_date_package_report.md             | 30 +++++--------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
index 22c81e2661c3..2735534b0bc9 100644
--- a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
+++ b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
@@ -7,23 +7,11 @@ assignees: ''
 
 ---
 
-##### Package details
-
 - Package name:
-<!--
-Search your package here: https://search.nixos.org/packages?channel=unstable
-
-If there already is an open PR for the package, take this version as the current one and link to the PR
--->
-- Current version:
-- Desired version:
-
-<!-- If this is a backporting request, fill in this section, otherwise remove it -->
-- [ ] This is a backporting request.
-- Current stable version:
-
-###### Checklist
-
+- Latest released version:
+<!-- Search your package here: https://search.nixos.org/packages?channel=unstable -->
+- Current version on the unstable channel:
+- Current version on the stable/release channel:
 <!--
 Type the name of your package and try to find an open pull request for the package
 If you find an open pull request, you can review it!
@@ -31,12 +19,10 @@ There's a high chance that you'll have the new version right away while helping
 -->
 - [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
 
-##### Notify maintainers
-
-<!-- If the search.nixos.org result shows no maintainers, tag the person that last updated the package -->
+**Notify maintainers**
 
-maintainers:
+<!-- If the search.nixos.org result shows no maintainers, tag the person that last updated the package. -->
 
-###### Note for maintainers
+-----
 
-Please tag this issue in your PR.
+Note for maintainers: Please tag this issue in your PR.
