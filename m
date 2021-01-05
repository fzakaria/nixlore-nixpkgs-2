From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita-manjaro: 1.6 -> 1.8
Date: Tue, 05 Jan 2021 20:46:30 +0000
Message-ID: <108421.c754889161@nixpkgs.nixlore.dev>
In-Reply-To: <108421@nixpkgs.nixlore.dev>
References: <108421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108421#issuecomment-754889161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 108421` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package marked as broken and skipped:
> > ```
> > * marwaita-manjaro
> > ```
> 
> I do not have access to a darwin machine to test on it.
> I do not see any details in [#108421 (checks)](https://github.com/NixOS/nixpkgs/pull/108421/checks) about building on darwin.
> So I do not know why it fails on darwin.
> 
> @SuperSandro2000 any clues?
> 
> Should the platform to this package be restricted to linux?

It is marked as broken because ``gtk-engines-2.20.2`` is. It is fine like this.
