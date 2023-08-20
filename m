From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] tweak wording
Date: Sun, 20 Aug 2023 13:33:38 +0000
Message-ID: <250352.patch.eeaca838f754@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/eeaca838f754fb8dc23154038eebf56722acb21d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 58f0dd0fd5d1..8f82bcc60dc1 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -25,12 +25,13 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 
 Each new package has a cost for the maintainers, Hydra and users downloading
 Nixpkgs. Before adding a new package, please consider the following questions:
-* Does the package have a release?
+* Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.
 * How realistic is it that it will be used by other people?
 * Are you going to maintain the package?
 
 If any of these questions' answer is no, then you should probably not add the
-package.
+package. This is a general framework of understanding and exceptions might
+apply.
 
 ---
 
