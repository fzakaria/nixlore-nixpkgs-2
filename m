From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Mon, 18 Jul 2022 12:24:03 +0000
Message-ID: <181237.c1187273666@nixpkgs.nixlore.dev>
In-Reply-To: <181237@nixpkgs.nixlore.dev>
References: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237#issuecomment-1187273666
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is realted, but `network-local-commands.service` also fails on my machines with the following error (`journalctl -x` output):
> 
> ```
> Jul 18 10:05:21 schwarzbaer systemd[1]: network-local-commands.service: Bound to unit network-setup.service, but unit isn't active.
> Jul 18 10:05:21 schwarzbaer systemd[1]: Dependency failed for Extra networking commands..
> ░░ Subject: A start job for unit network-local-commands.service has failed
> ░░ Defined-By: systemd
> ░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
> ░░
> ░░ A start job for unit network-local-commands.service has finished with a failure.
> ░░
> ░░ The job identifier is 91 and the job result is dependency.
> ```
> 
> It may be related to [ec00b4b](https://github.com/NixOS/nixpkgs/commit/ec00b4bb1186719bbee30a89ca7f519c30001abd), see #179163, but I do not know.

Thanks for finding that 

Could one of you test the PR https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules if it works ill merge
