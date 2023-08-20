From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] more re-wording
Date: Sun, 20 Aug 2023 13:33:42 +0000
Message-ID: <250352.patch.d5f8b87b2ece@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/d5f8b87b2ece652c722a0091c793465e005f6406
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index f9150a464ae0..2d05762d57ca 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -25,10 +25,10 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 
 Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading
 Nixpkgs. Before adding a new package, please consider the following questions:
-* Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.
+* Is the package ready for general use? We don't want to include projects that are going to be abandoned immediately. In case of doubt, check with upstream.
 * Does the project have a license?
-* How realistic is it that it will be used by other people?
-* Are you going to maintain the package? A good time-frame would be for at least the next release or longer.
+* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
+* Are you going to maintain the package? You should care enough about the package to be willing to maintain it for at least one release life-cycle.
 
 If any of these questions' answer is no, then you should probably not add the
 package. This is a general framework of understanding and exceptions might
