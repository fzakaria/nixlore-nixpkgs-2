From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] sway: 1.6 -> 1.6.1, wlroots: 0.13.0 -> 0.14.0
Date: Mon, 28 Jun 2021 10:31:48 +0000
Message-ID: <128459.c869570889@nixpkgs.nixlore.dev>
In-Reply-To: <128459@nixpkgs.nixlore.dev>
References: <128459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128459#issuecomment-869570889
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is really a good idea. Maybe we should wait a bit to see if anyone on nixos-unstable experiences any regressions with wlroots 0.14? I also thought you wanted to test this for ~10 days first (https://github.com/NixOS/nixpkgs/issues/127413#issuecomment-869134761) - or was that just for that issue and not the backport? Additionally I though we intended to backport the wlroots update as `wlroots_0_14` (https://github.com/NixOS/nixpkgs/pull/128036#issuecomment-868341743) or are you against that idea?

The `libdrm` update is also a bit scary (lots of rebuilds) but at least I've never heard of any `libdrm` regressions since I started maintaining it a few releases ago or so.

Anyway, just some things to consider, this isn't a hard objection / veto.

PS: Ideally we should also state the reason: "4. When the reason to backport is not obvious from the original commit message, use git cherry-pick -xe <original commit> and add a reason."
