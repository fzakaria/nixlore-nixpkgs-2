From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 02 Mar 2021 08:29:50 +0000
Message-ID: <105026.c788723743@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-788723743
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash a bunch of fixes landed in staging since the last rebase:
> [...]
> Another rebase would be great to see where we stand. Some things are waiting:

I'll hopefully rebase this soon.

>  Some things are waiting:

I don't know if I can add much to these pull requests. I certainly agree with the motivation and they look sensible, but the maintainers for those packages are probably the people who should be reviewing them.

> Also let me know what you think I should do with [#105026 (comment)](https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-785671775).

>> I cannot make a standalone PR, because it depends on `stdenv.targetPlatform.darwinArch`

I've extracted the relevant set of commits for `darwinArch` and `-arch` flags to #114817. If that's merged, then we can start using `darwinArch` in other PRs.
