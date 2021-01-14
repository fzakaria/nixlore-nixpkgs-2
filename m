From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Thu, 14 Jan 2021 23:16:24 +0000
Message-ID: <108739.c760538110@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-760538110
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I think it is pretty clear that the user needs to check `man 1 redshift` or `man 1 gammastep` to discover the options. IMO, the examples make it quite clear on how to proceed from here on, and the asserts are there only to avoid silly mistakes.

> The intention being that the option listing should give a good idea of how the module can be configured for common use cases. This is also mentioned in the RFC.

If we really think about it the most common usage of redshift can be argued with either location set explicitly or using Geoclue2. `dawn-time` and `dusk-time` does seems to me quite niche cases (I only cited them because I use them, but most people I know doesn't use it and prefer automatic configuration).

But if this is the only way to have this PR merged, ok, I will do it as you described. But I still don't concur with all the reasons described in it.
