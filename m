From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oomd: monitor some slices by default
Date: Fri, 14 Apr 2023 11:35:11 +0000
Message-ID: <225747.c1508371947@nixpkgs.nixlore.dev>
In-Reply-To: <225747@nixpkgs.nixlore.dev>
References: <225747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225747#issuecomment-1508371947
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this change proposal was last updated on 2021-03-30, so it doesn't include the recent changes this PR brings to NixOS.

It's still informative about enabling oomd by default though, for instance [here](https://fedoraproject.org/wiki/Changes/EnableSystemdOomd#How_will_this_work_if_everything_is_in_the_same_cgroup?):
> #### How will this work if everything is in the same cgroup?
> It will not work as systemd-oomd acts on a per-cgroup level. Applications will need to spawn processes into separate cgroups (e.g. with systemd-run) or use a desktop environment (e.g. GNOME, KDE) that does this for them.

So should we make `enableUserSlices` opt-in?
