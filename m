From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-review broken due to nixpkgs "linux_xanmod_tt: remove" commit
Date: Tue, 01 Nov 2022 20:08:05 +0000
Message-ID: <199030.c1299077375@nixpkgs.nixlore.dev>
In-Reply-To: <199030@nixpkgs.nixlore.dev>
References: <199030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199030#issuecomment-1299077375
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Describe the bug
>
> `nixpkgs-review pr <PR>` fails for me now with `error: linux_xanmod_tt was removed because upstream no longer offers this option`.
> ### Steps To Reproduce
>
> Steps to reproduce the behavior:
>
>     1. `nixpkgs-review pr 198904`
>
>     2. Watch it fail with `error: linux_xanmod_tt was removed because upstream no longer offers this option`
>
>
> ### Expected behavior
>
> nixpkgs throws are made so that `nixpkgs-review` still works(?).
> ### Additional context
>
> The problematic change was done a day ago: [0a242b1](https://github.com/NixOS/nixpkgs/commit/0a242b15735b7375e9842d54545f3b8dd93c3ddf), cc @fortuneteller2k.

If you rebase the pr on top of the latest nixpkgs it works.
