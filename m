From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] CONTRIBUTING.md: Move boot loader-specific sentence to pkgs/README.md
Date: Mon, 24 Jul 2023 21:20:33 +0000
Message-ID: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/de5a39f5e7d8ed4d9914e6e41de0834351ad3142
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a rewrite at some point..
---
 CONTRIBUTING.md | 2 --
 nixos/README.md | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 2154271a6412..bb666850ae8b 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -506,8 +506,6 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
 ## Commit conventions
 [commit-conventions]: #commit-conventions
 
-- When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people’s installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from \@edolstra.
-
 - Create a commit for each logical unit.
 
 - Check for unnecessary whitespace with `git diff --check` before committing.
diff --git a/nixos/README.md b/nixos/README.md
index 7f66a132fb94..b3cd9d234fa6 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -10,6 +10,8 @@ You can add new module to your NixOS configuration file (usually it’s `/etc/ni
 
 ## Reviewing contributions
 
+When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people’s installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from \@edolstra.
+
 ### Module updates
 
 Module updates are submissions changing modules in some ways. These often contains changes to the options or introduce new options.
