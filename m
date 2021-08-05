From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: remove unnecessary parentheses
Date: Thu, 05 Aug 2021 14:00:57 +0000
Message-ID: <132787.patch.8d6516180162@nixpkgs.nixlore.dev>
In-Reply-To: <132787@nixpkgs.nixlore.dev>
References: <132787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132787/commits/8d6516180162c93d30a99db0665cbce39b758858
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/node.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/node.section.md b/doc/languages-frameworks/node.section.md
index 847db22941fd..e04932a492d1 100644
--- a/doc/languages-frameworks/node.section.md
+++ b/doc/languages-frameworks/node.section.md
@@ -39,7 +39,7 @@ To add a package from NPM to nixpkgs:
  1. Modify `pkgs/development/node-packages/node-packages.json` to add, update
     or remove package entries to have it included in `nodePackages` and
     `nodePackages_latest`.
- 2. Run the script: `(cd pkgs/development/node-packages && ./generate.sh)`.
+ 2. Run the script: `cd pkgs/development/node-packages && ./generate.sh`.
  3. Build your new package to test your changes:
     `cd /path/to/nixpkgs && nix-build -A nodePackages.<new-or-updated-package>`.
     To build against the latest stable Current Node.js version (e.g. 14.x):
