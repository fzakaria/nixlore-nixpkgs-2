From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.9.0 -> unstable-2021-01-14
Date: Wed, 03 Mar 2021 20:31:45 +0000
Message-ID: <114550.c790035406@nixpkgs.nixlore.dev>
In-Reply-To: <114550@nixpkgs.nixlore.dev>
References: <114550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114550#issuecomment-790035406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't but there must be a reason why the developers haven't released the current unstable version yet and some people value stability more than I do.

I take a wild guess: Lack of time.

> Keep in mind that this PR will make it into nixos-stable in ~3 months which will likely not have unstable updates backported to it.

You can backport any updates if you think they are necessary. The main reason that many updates are not backported is that we lack the man power to do it.

There is no reason here to introduce another version of exa. Just update the current stable version to an unstable one and if we need an update on stable just backport it.
