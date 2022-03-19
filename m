From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Sat, 19 Mar 2022 08:39:42 +0000
Message-ID: <164163.c1072969805@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1072969805
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the meat of this PR is d6e2d3670ffc42665fd1d884b550c548a365fb82. I've extracted the `--chdir` thing into https://github.com/NixOS/nixpkgs/pull/164746.

> I think that perhaps adding a `wrapBinaryGAppsHook`, and to migrate packages to it one by one, could be a good idea since this transition is so intimidating.

Seems a lot more intimidating to me given there are 700+ files mentioning `wrapGAppsHook`. I don't think this PR is *that* scary, but it probably does require a hydra jobset to see if anything more breaks.
