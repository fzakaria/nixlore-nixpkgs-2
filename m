From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CONTRIBUTING.md: update blurb
Date: Wed, 10 May 2023 03:52:52 +0000
Message-ID: <230994.patch.cf7fda4c5967@nixpkgs.nixlore.dev>
In-Reply-To: <230994@nixpkgs.nixlore.dev>
References: <230994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230994/commits/cf7fda4c5967a118bb31d1ba3e81d2db2922ba8e
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index bb9e38df8bc2..95e3294fae04 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -51,13 +51,11 @@ Below is a short excerpt of some points in there:
 
 See the nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
 
-## First Time contributors
+## Becoming a maintainer
 
-You will need to add yourself to [maintainers](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers)
+Being a nixpkgs maintainer means taking long-term responsibility for at least one package or module. First-time maintainers should start a pull request for a package by adding themselves to `maintainers/maintainer-list.nix` in a separate commit titled `maintainers: add alice`, before referencing themselves in the changes for the package.
 
-Your pr should have two commits:
-- `maintainers: add lizelive`
-- `starsector: 0.95.1a-RC6 -> 0.96a-RC7`
+See the nixpkgs manual on the [maintainers meta-attribute](https://nixos.org/nixpkgs/manual/#var-meta-maintainers).
 
 ## Writing good commit messages
 
