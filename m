From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CONTRIBUTING.md: remove historical trivia
Date: Fri, 16 Jun 2023 17:44:07 +0000
Message-ID: <238126.patch.2c7d7e428c64@nixpkgs.nixlore.dev>
In-Reply-To: <238126@nixpkgs.nixlore.dev>
References: <238126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238126/commits/2c7d7e428c64381ec025f30060fe240c70f52fd8
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The transition to markdown is done now and the historical trivia is not
helpful for first time contributers who are the primary audience for
this document. Telling the user to edit a file by editing a file is
superfluous.
---
 CONTRIBUTING.md | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 1ba2ae48da4e..694cbcd1a36c 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -128,19 +128,6 @@ Anything that does not cause user or downstream dependency regressions can be ba
 - Services which require a client to be up-to-date regardless. (E.g. `spotify`, `steam`, or `discord`)
 - Security critical applications (E.g. `firefox`)
 
-## Generating 23.11 Release Notes
-<!--
-note: title unchanged even though we don't need regeneration because extant
-PRs will link here. definitely change the title for 23.11 though.
--->
-
-Documentation in nixpkgs is transitioning to a markdown-centric workflow. In the past release notes required a translation step to convert from markdown to a compatible docbook document, but this is no longer necessary.
-
-Steps for updating 23.11 Release notes:
-
-1. Edit `nixos/doc/manual/release-notes/rl-2311.section.md` with the desired changes
-2. Commit changes to `rl-2311.section.md`.
-
 ## Reviewing contributions
 
 See the nixpkgs manual for more details on how to [Review contributions](https://nixos.org/nixpkgs/manual/#chap-reviewing-contributions).
