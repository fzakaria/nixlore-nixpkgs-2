From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Mon, 20 Jun 2022 11:54:52 +0000
Message-ID: <175335.c1160353103@nixpkgs.nixlore.dev>
In-Reply-To: <175335@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#issuecomment-1160353103
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @majestrate So I'm currently using my module, and sometimes Lokinet fails to connect to an exit node automatically _at boot_ ; I must restart the service manually. Is it a known issue on your side ?
> > 
> > if you use the lokinet-vpn tool then yeah it is known. that is for temp one shot exit allocation, try setting via config file, network section, add one or more `exit-node=exitgoeshere.loki` that is the preferred method for setting exits.
> 
> I am setting it up with the config file. So then you think it's a problem from our side ?

maybe, however there is also an issue with the route poker i have noticed myself that occurs early start up in which it does not add the route specs for putting traffic over the vpn interface owned by lokinet. the windows approach works here (off then on again) but it is likely that going on here, it is our bug. i do not think we have it tracked in our issue tracker right now, i will file one as it is now not just me.
