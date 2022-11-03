From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 23:43:50 +0000
Message-ID: <199243.c1302796674@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302796674
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be done without this PR.

That's not an excuse to block this PR, as it has a valid use case.

> lol, thanks. I think I've already been doing enough go maintenance in nixpkgs the last couple of years.

There may be someone else, the point is that there's no need to wait for that someone else to productively unblock people downstream - the end users of `nixpkgs` the project exists for in the first place. Upstream fixing is a noble undertaking that may happen along the way, it doesn't have to block the main purpose of delivering `pkgs.<name>` to end users.

> The down side is the nixpkgs go maintainers getting stuck with a mess that needs to be cleaned up.

A similar kind of situation is happening almost on every GHC Haskell release, but people do [create patches, overrides, and hooks](https://github.com/NixOS/nixpkgs/blob/ea469446d8ab8b3a951f3332d4c943d2773bd3f5/pkgs/development/haskell-modules/overrides.nix) to fix the majority of the available package set in bulk for a new compiler version. They also propagate changes to the upstream packages in parallel. With a decent amount of documentation and naming conventions it's even maintainable.
