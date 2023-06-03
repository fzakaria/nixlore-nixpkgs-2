From: "Martin Wurm" <git@mart-w.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: Remove unnecessary patch note
Date: Sat, 03 Jun 2023 14:07:58 +0000
Message-ID: <235768.patch.0320e2c87e80@nixpkgs.nixlore.dev>
In-Reply-To: <235768@nixpkgs.nixlore.dev>
References: <235768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235768/commits/0320e2c87e80b37c0b6c836060df25853ec441e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breaking change in this patch note has been reverted for now, see #226088.

(cherry picked from commit 22513042e6c2905f3f749088a2c4aaeb650a1716)
---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 16097902666f..c3263dd5327c 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -192,8 +192,6 @@ In addition to numerous new and updated packages, this release has the following
   };
   ```
 
-- Many `services.syncthing` options have been moved to `services.syncthing.settings`, as part of [RFC 42](https://github.com/NixOS/rfcs/pull/42)'s implementation, see [#226088](https://github.com/NixOS/nixpkgs/pull/226088).
-
 - `podman` now uses the `netavark` network stack. Users will need to delete all of their local containers, images, volumes, etc, by running `podman system reset --force` once before upgrading their systems.
 
 - `git-bug` has been updated to at least version 0.8.0, which includes backwards incompatible changes. The `git-bug-migration` package can be used to upgrade existing repositories.
