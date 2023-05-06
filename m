From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome.zenity:_3.91.0_=E2=86=92_3.92.0?=
Date: Sat, 06 May 2023 06:16:22 +0000
Message-ID: <230084.c1537064173@nixpkgs.nixlore.dev>
In-Reply-To: <230084@nixpkgs.nixlore.dev>
References: <230084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230084#issuecomment-1537064173
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tested:

- Budgie - Looks good, already [fixed in 10.7.2](//github.com/BuddiesOfBudgie/budgie-desktop/commit/b4949dfc1b46be44eb624c6e8d18462741915950)
- Cinnamon - No issues yet but [muffin has no support](//github.com/linuxmint/muffin/issues/666)
- GNOME - Looks good, not using zenity [since this PR](//gitlab.gnome.org/GNOME/mutter/-/merge_requests/2370)
- MATE - No serious issues but xxx is not responding window [no longer shows](//github.com/mate-desktop/marco/issues/755)
- Pantheon - Looks good, not using zenity [since this PR](https://github.com/elementary/gala/pull/1327/files)

(Did not test xfce but [search result](https://github.com/search?q=org%3Axfce-mirror%20zenity&type=code) does not show zenity)

(To be clear this PR has no breaking change, these issue came out from previous bumps)
