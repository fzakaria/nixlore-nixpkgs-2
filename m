From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: prefix number with underscore
Date: Mon, 17 Aug 2020 23:28:45 +0000
Message-ID: <95553.c675164963@nixpkgs.nixlore.dev>
In-Reply-To: <95553@nixpkgs.nixlore.dev>
References: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553#issuecomment-675164963
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think adding it to ofborg is a productive use of time as there has been some discussions about moving things away from ofborg. Bus factor is also an issue so I don't want to add more things there anyway.

I don't want to add it as a check that runs on hydra as that depends on someone noticing and caring about it enough to unbreak it, I think we have enough things already that we don't know are broken until after a PR is merged (e.g. the manuals).

I'm happy to implement this and other maintainer checks (e.g. check `github` has a matching `githubId`) via an action that actually catches the errors before merge, when we can actually use actions.
