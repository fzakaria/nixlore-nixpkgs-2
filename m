From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Allow read access to /etc
Date: Tue, 14 Jun 2022 07:14:58 +0000
Message-ID: <151642.c1154806356@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642#issuecomment-1154806356
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not that worried about things reading /etc - that's what the directory is for.
> 
> Several other units in NixOS (including tor) add the whole of `/etc` (which gets generated and managed by nixos, with most files residing in the nix store). One reason I would prefer /etc is that it's not easy to predict which files may be necessary. Your example, for example (heh), doesn't include `/etc/nsswitch.conf` and `/etc/hosts`, which all are relevant to name service resolution.
 
Indeed, I had all external integration disabled, so I never noticed this. I run Navidrome in a container now, so I'm fine with approach.
