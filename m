From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <7226587+thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] release-notes: Remove post-merge duplicated entry
Date: Thu, 25 May 2023 11:39:52 +0000
Message-ID: <233975.patch.aaf347777ce8@nixpkgs.nixlore.dev>
In-Reply-To: <233975@nixpkgs.nixlore.dev>
References: <233975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233975/commits/aaf347777ce88c795ce09a994a9d079277341723
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index d1ac440c6e23..7885403ea7c7 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -22,8 +22,6 @@ In addition to numerous new and updated packages, this release has the following
 - systemd has been updated from v252 to v253, see [release notes](https://github.com/systemd/systemd/blob/main/NEWS#L21-L677) for more info.
     - Updating with `nixos-rebuild boot` and `reboot` is recommended, since in some rare cases the `switch` into the new generation on a live system might fail due to missing mount units.
 
-- Cinnamon has been updated to 5.6, see [the pull request](https://github.com/NixOS/nixpkgs/pull/201328#issue-1449910204) for what is changed.
-
 - GNOME has been updated to version 44. Please see the [release notes](https://release.gnome.org/44/) for details.
 
 - KDE Plasma has been updated to v5.27, see [the release notes](https://kde.org/announcements/plasma/5/5.27.0/) for what is changed.
