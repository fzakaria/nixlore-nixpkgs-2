From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] expand the reasoning a bit more
Date: Sun, 20 Aug 2023 12:59:08 +0000
Message-ID: <250344.patch.c67b737cd4d8@nixpkgs.nixlore.dev>
In-Reply-To: <250344@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344/commits/c67b737cd4d81303dc9cdaeb6f7b6f4be42a2ae7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 2d91b22ea2ab..0f4e9f1eadbb 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -10,10 +10,23 @@ The main responsibility of a maintainer is to keep the packages they maintain
 in a functioning state, and keep up with updates. In order to do that, they
 are empowered to make decisions over the packages they maintain.
 
-By default, we expect committers to wait at least a week before merging
+That being said, the maintainer is not alone proposing changes to the
+packages. Anybody (both bots and humans) can send PRs to bump or tweak the
+package.
+
+We also allow other non-maintainer committers to merge changes to the package,
+provided enough time and priority has been given to the maintainer.
+
+For most packages, we expect committers to wait at least a week before merging
 changes on packages they are not maintaining. This should leave enough time
-for the maintainers to provide feedback. The only exception would be for tiny
-version bumps and security updates that could be merged faster.
+for the maintainers to provide feedback.
+
+For critical packages, this convention needs to be negociated with the
+maintainer. A critical package is one that causes mass-rebuild, or where an
+author is listed in the CODEOWNERS file.
+
+In case of critical security updates, the security team might override these
+heuristics in order to get the fixes in as fast as possible.
 
 In case of conflict, the maintainer takes priority and is allowed to revert
 the changes. This can happen for example if the maintainer was on holiday.
