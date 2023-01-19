From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] README: use relative links to CONTRIBUTING.md
Date: Thu, 19 Jan 2023 13:59:18 +0000
Message-ID: <211584.patch.4c55d256cdc3@nixpkgs.nixlore.dev>
In-Reply-To: <211584@nixpkgs.nixlore.dev>
References: <211584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211584/commits/4c55d256cdc3eec67ef0f5775d22da72b92c993e
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s two different ways of viewing rendered versions of the Markdown
files in this repo. You can either

1. view them on GitHub or
2. clone the repo and open them using a program like Okular [1].

Before this change, option 2 was a little bit inconvenient. When you
clicked on either of the links to CONTRIBUTING.md, it would take you to
GitHub instead of opening up the Markdown file locally.

[1]: <https://okular.kde.org/>
---
 README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/README.md b/README.md
index 5e616eff2f52..796934a3e304 100644
--- a/README.md
+++ b/README.md
@@ -8,7 +8,7 @@
 </p>
 
 <p align="center">
-  <a href="https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md"><img src="https://img.shields.io/github/contributors-anon/NixOS/nixpkgs" alt="Contributors badge" /></a>
+  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/github/contributors-anon/NixOS/nixpkgs" alt="Contributors badge" /></a>
   <a href="https://opencollective.com/nixos"><img src="https://opencollective.com/nixos/tiers/supporter/badge.svg?label=supporters&color=brightgreen" alt="Open Collective supporters" /></a>
 </p>
 
@@ -73,7 +73,7 @@ Community contributions are always welcome through GitHub Issues and
 Pull Requests.
 
 For more information about contributing to the project, please visit
-the [contributing page](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
+the [contributing page](CONTRIBUTING.md).
 
 # Donations
 
