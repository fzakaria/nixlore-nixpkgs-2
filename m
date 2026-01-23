From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 23 Jan 2026 18:39:55 +0000
Message-ID: <225601.c3791735112@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3791735112
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > if you want i can close my PR
> 
> Yeah, I did some cleanup here, so let's base it off of this.
> 
> Btw, I noticed you renamed config -> settings. IIRC I went with "config" despite the convention because i2pd has 2 places I would consider "settings": router config and tunnels. We could change it back if this actually makes it more confusing.
> 
> And it's probably a good idea to add maintainers for the module, since the person maintaining the i2pd package appears to be totally disengaged.

ok, please add me as a maintainer. also i dont like the whole inherit lib thing (its afaik an antipattern).
