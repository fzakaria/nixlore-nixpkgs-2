From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 15:13:11 +0000
Message-ID: <107798.c751744778@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751744778
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The primary motivation was to match the systemd unit settings provided by Hashicorp [here](https://learn.hashicorp.com/tutorials/consul/deployment-guide#configure-systemd).
> 
> Great. Maybe you can submit a PR to actually include that `systemd` unit in the upstream code repository. If upstream maintains and ships a `systemd` unit we can utilize this unit via `systemd.packages` and automatically stay (mostly) in sync with the upstream unit.

I agree with you here. Is an upstream unit a blocker to get this PR merged? This service hasn't seen any maintenance in NixOS for a while, so I do think there's benefit to getting this in before an upstream unit is merged.
