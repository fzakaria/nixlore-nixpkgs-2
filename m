From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,doc: use networkmanager and nmtui on the non-graphical installer for better UX
Date: Mon, 07 Nov 2022 12:45:07 +0000
Message-ID: <199777.c1305557354@nixpkgs.nixlore.dev>
In-Reply-To: <199777@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777#issuecomment-1305557354
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor yes, but it is a bit stressful, as well. The navigation isn't quite as intuitive for the simple case. I should probably mention it in the docs for the edu/enterprise case.

What I really want is to implement dynamic upstream CLI completion so that you can just do `ifwifi<TAB>` and do the right thing.

This "requirement" is based on my observation that the moment you're on the terminal without internet and no `nix` command is working out of the box (and you can't get additional.packages from the cache) was always generally quite stressful for me. ("Will it work?" "Can I remember how to connect?"). Relevant here: it doesn't happen that often, so I regularly don't remember, it is also unfriendly to new users.

So I want to make the happy path as straight forward as possible.

Several upstream PRs to improve `iwifi` are already created and should percolate into `nixpkgs` over time.
