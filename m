From: "Simarra" <loic.martel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cozy-drive: init - release-note
Date: Sat, 05 Mar 2022 10:19:25 +0000
Message-ID: <162870.patch.dfd8ae950c3a@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/dfd8ae950c3a09bcc0f0d7b3c3bc95b5bf0b31c7
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delete useless release note entry.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/doc/manual/release-notes/rl-2111.section.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 1354d0e1f637..0b0ffc4b03b6 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -264,8 +264,6 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
 
 - The `isabelle` package has been upgraded from 2020 to 2021
 
-- The `cozy-drive` package has been added. v3.29.0.
-
 - the `mingw-64` package has been upgraded from 6.0.0 to 9.0.0
 
 - `tt-rss` was upgraded to the commit on 2021-06-21, which has breaking changes. If you use `services.tt-rss.extraConfig` you should migrate to the `putenv`-style configuration. See [this Discourse post](https://community.tt-rss.org/t/rip-config-php-hello-classes-config-php/4337) in the tt-rss forums for more details.
