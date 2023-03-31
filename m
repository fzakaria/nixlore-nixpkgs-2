From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: add option to disable starting graphical-session
Date: Fri, 31 Mar 2023 11:25:26 +0000
Message-ID: <218716.c1491773172@nixpkgs.nixlore.dev>
In-Reply-To: <218716@nixpkgs.nixlore.dev>
References: <218716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218716#issuecomment-1491773172
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for never responding btw. Unfortunately I cannot review this as I've switched to Sway to avoid graphical login/display managers but I should've still responded. If there are no `meta.maintainers`, like in this case, I usually use `git log` to check who frequently made relevant changes (but in this case it doesn't look that good... :o). Might be worth a try to ask via Matrix and/or Discord but I'm not sure. I guess you could also look for similar PRs and issues to see who handled them. We'd really need maintainers for this module or a team for that area (`maintainers/team-list.nix`).

Hey @primeos, no worries! I will try to ask around... I'm not quite sure of what you are implying by "I've switched to Sway to avoid graphical login/display managers" though, I am on sway too and this problem occurs with basically any systemd service that have a target on graphical-session. Many services from home-manager are like that (wlsunset for instance, or even waybar if you set the option `systemd.enable`). This problem never occurs if you have no systemd service with that kind of target and you have everything in your sway config with some `exec` though.
