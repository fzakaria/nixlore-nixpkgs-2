From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 16 Aug 2023 14:05:48 +0000
Message-ID: <248547.c1680683778@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1680683778
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> off-by-default (i.e. an extra `glibc-with-ldfallback`, opt-in) immediately while trying to upstream the patch in parallel

Even though I'm mostly opposed to adding this fallback on something so core/critical, this^ approch sounds fair to me. I know getting a review for something major like glibc is probably going to take forever and have a lot of churn, so it feels bad to block what might be a quick fix for the python many Linux abi and Steam.

I'm going to have to defer to others though in terms of whether this adds too much complexity to the already massive nixpkgs.

@Atry If you have any more examples, or can find examples of packages that can be fixed with this change, I think that would make for a really strong argument for merging this PR. (basically showing this is a general technique/hack instead of just a hack that should be done inside of steam and python)
