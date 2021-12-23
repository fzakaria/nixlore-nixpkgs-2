From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Allow read access to /etc
Date: Thu, 23 Dec 2021 13:05:46 +0000
Message-ID: <151642.c1000291171@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642#issuecomment-1000291171
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, my impression is that nix-defined service units are preferable in nixpkgs.

Some people feel that way. Some people feel the opposite. I'm of the opinion that when upstream ships bad units and isn't accepting changes we should pretend they don't exist. If upstream accepts changes and has good units it feels like a wasted opportunity to ignore them. Plus free review from application authors.

> Plus, the unit defined here is a little bit more safety-conscious 

Great! So can we get those changes merged upstream as well? If not, that is ok because we can always add additional changes to the upstream unit in what we ship with NixOS. `systemd` is great at merging various sources of units: upstream, distro, and sysadmin.

> but this one-line diff restores all the functionality that I could test (:

And for that reason alone I think we should merge this. After this PR, though, maybe worth a conversation about whether we can make use of the upstream unit.

I'm not familiar with this software so I'll wait for an approval by someone before I click merge.

Thanks!
