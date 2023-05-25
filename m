From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <7226587+thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Mention the Nix update in the 23.05 release notes
Date: Thu, 25 May 2023 11:39:50 +0000
Message-ID: <233975.patch.d66ca8f65c44@nixpkgs.nixlore.dev>
In-Reply-To: <233975@nixpkgs.nixlore.dev>
References: <233975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233975/commits/d66ca8f65c4464252030d6525c40c6950f0ebe91
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Links to the corresponding release notes, and mentions https://github.com/NixOS/nix/issues/8259 which isn't included in it (and is somewhat important since it's a language semantics change)
---
 nixos/doc/manual/release-notes/rl-2305.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 996714830d38..44ca4e09b78a 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -18,6 +18,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 
   - glibc: 2.35 -\> 2.37
 
+  - default Nix: 2.11 -\> 2.13. This includes in particular a [small language change](https://github.com/NixOS/nix/issues/8259) altering the way floats are represented in `builtins.toJSON`.
+    See the release notes for [2.13](https://nixos.org/manual/nix/stable/release-notes/rl-2.13.html) and [2.14](https://nixos.org/manual/nix/stable/release-notes/rl-2.14.html) for more info.
+
 - Cinnamon has been updated to 5.6, see [the pull request](https://github.com/NixOS/nixpkgs/pull/201328#issue-1449910204) for what is changed.
 
 - GNOME has been upgraded to version 44. Please see the [release notes](https://release.gnome.org/44/) for details.
