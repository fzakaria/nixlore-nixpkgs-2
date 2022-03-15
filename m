From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-settings-daemon338: fix build with meson 0.61
Date: Tue, 15 Mar 2022 14:10:57 +0000
Message-ID: <164266.c1068033661@nixpkgs.nixlore.dev>
In-Reply-To: <164266@nixpkgs.nixlore.dev>
References: <164266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164266#issuecomment-1068033661
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edited)

I am not sure whether the GNOME 42 bump can be merged in a short period, and I am also not sure whether the GNOME 42 PR will bump everything. I will leave the decision to jtojnar... I have no motivation to test building other packages, so I am happy to just close this if requested.

For informative purpose, some other GNOME packages *that I know* does not build with 0.61 on d9f692405b7f5ade62ddde890f09bf701ae3b2b6 without fixing:

- gnome.gnome-settings-daemon
- gnome.gnome-disk-utility
- gnome.gnome-sound-recorder
- gnome.gnome-sudoku
- gnome.gnome-tetravex
- gnome.gnome-weather
- gnome.hitori
- gnome.polari
- gnome.simple-scan
- gnome.totem
- gnome.gucharmap
- gnome.gnome-user-share
- gnome.gnome-books
- gnome.gnome-shell
- gnome.gnome-terminal

(More edit): ~~The previous commits are kept here: https://github.com/bobby285271/nixpkgs/tree/gnome-meson~~ deleted, I think I have addressed most of them in other PRs.
