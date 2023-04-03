From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Mon, 03 Apr 2023 10:38:42 +0000
Message-ID: <224457.c1494084278@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1494084278
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Budgie:** Though there is no release freeze ping team for this, I want to mention that [Budgie desktop](//blog.buddiesofbudgie.org/) is now [available](//github.com/NixOS/nixpkgs/pull/216737) thanks to `@FedericoSchonborn`'s work.

- **Cinnamon:** No blockers. We will likely ship 5.6 for 23.05 unfortunately since their release schedule [clashes with ours](//github.com/NixOS/nixpkgs/pull/201328#issuecomment-1327006166), otherwise we are in good state. Note that cjs 5.8 will support mozjs 102 but [cjs 5.6 still uses 78](//github.com/NixOS/nixpkgs/issues/157874).

- **GNOME:** I am trying to list some of the blockers I can think of [here](//github.com/NixOS/nixpkgs/projects/53#column-19392674) to get [GNOME 44 PR](//github.com/NixOS/nixpkgs/pull/218143) merged, though `@jtojnar` should know the situation better. Ideally we can also land 44.1, which is scheduled on [April 22](//wiki.gnome.org/FortyFour).

- **Pantheon:** No blockers. We are now using mutter 43 (in [#218143](//github.com/NixOS/nixpkgs/pull/218143)) and all packages are up to date. I am aware of regressions in multitasking view introduced by [mutter](//github.com/elementary/gala/issues/1519) and [glib](//github.com/elementary/gala/issues/1580) update and will apply fixes once available.
