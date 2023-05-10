From: "lizelive" <github@lize.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CONTRIBUTING.md: add small blurb for first time contributors
Date: Wed, 10 May 2023 03:52:51 +0000
Message-ID: <230994.patch.2b4a54e92274@nixpkgs.nixlore.dev>
In-Reply-To: <230994@nixpkgs.nixlore.dev>
References: <230994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230994/commits/2b4a54e92274714153123cdfaf2080ac9e894664
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was confused about the maintainers file.
---
 CONTRIBUTING.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 82f8d022a92d..bb9e38df8bc2 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -51,6 +51,14 @@ Below is a short excerpt of some points in there:
 
 See the nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
 
+## First Time contributors
+
+You will need to add yourself to [maintainers](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers)
+
+Your pr should have two commits:
+- `maintainers: add lizelive`
+- `starsector: 0.95.1a-RC6 -> 0.96a-RC7`
+
 ## Writing good commit messages
 
 In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.
