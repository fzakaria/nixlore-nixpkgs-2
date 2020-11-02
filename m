From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] ipfs: refactor {0.6, 0.7} -> 0.7
Date: Mon, 02 Nov 2020 19:35:03 +0000
Message-ID: <102400.c720681025@nixpkgs.nixlore.dev>
In-Reply-To: <102400@nixpkgs.nixlore.dev>
References: <102400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102400#issuecomment-720681025
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS service that currently has no way of changing from the current default 0.6 version to the 0.7 version.
>
> I was pondering on whether to add a "pkg" option to the NixOS service in master and then backport to 20.09 but decided to backport the latest version instead.

I think we should do that instead. Per https://github.com/ipfs/go-ipfs/blob/master/docs/releases.md#release-version-numbers-aka-semver is used, so 0.x -> 0.y can be breaking, yet important fixes are not backported.

Maybe once they hit 1.0 we can reconsider.
