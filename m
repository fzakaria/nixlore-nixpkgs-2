From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test systemd-networkd-ipv6-prefix-delegation broken
Date: Wed, 26 Aug 2020 20:48:02 +0000
Message-ID: <96188.c681115605@nixpkgs.nixlore.dev>
In-Reply-To: <96188@nixpkgs.nixlore.dev>
References: <96188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-681115605
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir have you read [#96188 (comment)](https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-679266668)? If that's the case than it should make sense to e.g. assign `2001:db8::1` instead of `2001:db8::` to `eth1` of `isp` so that `router` can actually ping `isp` (instead of itself).
> 
> I'm not sure though if this fixes the `ping` problem that got introduced by the `iputils` bump as well but it seems like something that we should fix in any case to make sure that the test works as expected.

Yeah, that is what I've concluded as well. I've still no idea why the other wouldn't work but that is a valid solution. I am knocked out most of this week due to some medical conditions. If someone creates a PR I'll do my best to review / merge it.
