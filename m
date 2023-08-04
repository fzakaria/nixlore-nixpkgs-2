From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add `meta.mainProgram`
Date: Fri, 04 Aug 2023 10:01:04 +0000
Message-ID: <247049.c1665354222@nixpkgs.nixlore.dev>
In-Reply-To: <247049@nixpkgs.nixlore.dev>
References: <247049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247049#issuecomment-1665354222
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the warning I get from my config? Should I just make a different PR? Should I comment here to have it added?

Perhaps the best way to deal with it would be to make use of `nix-index` and add it to _all_ packages that have a `{outPath}/bin/{pname}` executable?

FYI, if we go with the "fill it in by hand" method, here are some packages that I would like to see added to this PR, since they produce warnings on my configurations:

* `exa`
* `rage`
* `rofi-rbw`
* `bat`
* `steamPackages.steam`
* `nginx-sso`
* `gawk`
* `flood`
* `drone-runner-docker`, `drone-runner-exec`, `drone`, `drone-cli`
* `woodpecker-server`, `woodpecker-agent`, `woodpecker-cli`

EDIT: ah well this was merged as-is, right before I submitted my comment. I am not a big fan of having tiny piece-meal PRs for these kinds of changes, but I guess I'll send mine with the aforementioned packages...

EDIT2: See #247095
