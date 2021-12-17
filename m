From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 14:01:07 +0000
Message-ID: <151082.c996744636@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-996744636
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can add a `boot.isVM` option, in the spirit of `boot.isContainer`?

Not a fan of such options, particularly when they're intended to remove things after the fact. The current solution is already more in the spirit of https://github.com/NixOS/nixpkgs/pull/148456 so I would consider depending on it to be somewhat of a regression. That said, I do think a use case may arise, but I'm not eager to add this option until we know for sure that we need it.
