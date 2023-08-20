From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] change the wording to be a bit more lax on losing maintainer status
Date: Sun, 20 Aug 2023 12:59:06 +0000
Message-ID: <250344.patch.a888774aefc9@nixpkgs.nixlore.dev>
In-Reply-To: <250344@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344/commits/a888774aefc9dd477c0e0fd092bda4bf973aab0c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index fd0c015c7e05..60a72f51ed4a 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -30,9 +30,13 @@ package's `meta.maintainers` list, and send a PR with the changes.
 
 ### How to lose maintainer status
 
-Maintainers that have become inactive for more than 3 months on a given
-package can be removed. This helps us keep an accurate view of what parts of
-nixpkgs are well maintained or not.
+Maintainers that have become inactive on a given package can be removed. This
+helps us keep an accurate view of what parts of nixpkgs are well maintained or
+not.
+
+The inactivity measure is currently not strictly enforced. We would typically
+look at it if we notice that the author hasn't reacted to package-related
+notifications for more than 3 months.
 
 The maintainer is welcome to come back at any time.
 
