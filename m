From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.20.5 -> 1.20.6
Date: Mon, 18 Apr 2022 17:05:53 +0000
Message-ID: <168740.c1101570702@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740#issuecomment-1101570702
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im not sure where the updated support tiers are but this 2019 list has aarch64-darwin at T7 no support sweat_smile
> 
> My stance is the same as before. Its aarch64 darwin is pretty popular among web devs etc so I dont mind putting a bit of extra work in but if its too much effort ill just mark it broken

I think in the [official tier list](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) it is 7, but it is actually higher than this because we have support and even have a team taking care of issues AFAIK. So it should be at least Tier 4, but I think it is actually considered a Tier 3.

Anyway, this is my opinion: I generally prefer to merge those PRs specially if the current version is already broken in `master`. Being merged in `master` also brings more attention to the issues (e.g.: people will either see the failure themselves or they will see on ZHF since they will actively look for Hydra failures).

However if the current version works in `master` them it is more of a choice really. Ideally we wouldn't introduce new known failures, however like I said `aarch64-darwin` is really low in the Tier list so it shouldn't matter too much either. So it is more of the maintainer choice what they want to do here.
