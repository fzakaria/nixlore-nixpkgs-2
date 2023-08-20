From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] offer alternative
Date: Sun, 20 Aug 2023 13:33:43 +0000
Message-ID: <250352.patch.7fae21eb99c8@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/7fae21eb99c81c2f3998db54509c6c81f6063003
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 2d05762d57ca..916fffb25adb 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -23,16 +23,21 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 
 ## Quick Start to Adding a Package
 
-Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading
-Nixpkgs. Before adding a new package, please consider the following questions:
+Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
+
+Before adding a new package, please consider the following questions:
+
 * Is the package ready for general use? We don't want to include projects that are going to be abandoned immediately. In case of doubt, check with upstream.
 * Does the project have a license?
 * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
 * Are you going to maintain the package? You should care enough about the package to be willing to maintain it for at least one release life-cycle.
 
 If any of these questions' answer is no, then you should probably not add the
-package. This is a general framework of understanding and exceptions might
-apply.
+package.
+
+This is section describes a general framework of understanding and exceptions might apply.
+
+Luckily it's pretty easy to maintain your own package set with Nix , which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.
 
 ---
 
