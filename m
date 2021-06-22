From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Tue, 22 Jun 2021 22:24:58 +0000
Message-ID: <127707.c866377519@nixpkgs.nixlore.dev>
In-Reply-To: <127707@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#issuecomment-866377519
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda isn't forcing every package that needs sqlalchemy 1.3.x to do its own seperate override going to be horrible for eval times? I strongly disagree with versioned attributes for widely used, backwards-incompatible packages being an antipattern.

For python packages, we just hold off updating packages which require a new version. Once a majority of the ecosystem switches, then we can move everything together. Unfortunately there's no isolation mechanisms within python to do this more gracefully
