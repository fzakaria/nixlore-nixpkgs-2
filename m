From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 15:06:10 +0000
Message-ID: <196624.c1284163835@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284163835
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no need for removing `polymc` and replacing it in my opinion, marking it as insecure is sufficient. We don't want to patronize our users, we just want to make them aware of the situation. It is up to them whether they trust the remaining developers and want to continue `polymc` or not.

There's a fair amount of discussion on this in #196480. I would like to wait to see if people want to maintain it (especially if the original maintainers still do). If they do, I'll change stuff in this PR so that the package still exists. If it isn't maintained I think we probably shouldn't keep it, given that it is also marked as insecure and has a fork that fixes this here made by many of the PolyMC maintainers, however I'm happy to have people who want to maintain it still do so instead
