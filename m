From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Wed, 12 Jul 2023 23:22:59 +0000
Message-ID: <240435.c1633327707@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1633327707
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and `nix-build -A pkgsCross.gnu64.bash` fail with:
>
> That failure is due to https://github.com/NixOS/nixpkgs/issues/40797 which is fixed by https://github.com/NixOS/nixpkgs/pull/238154.

I believe it's related, but that doesn't fix it entirely, see https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1616387863.

Note that all these things are unrelated to this PR, this PR only addresses c++ compilation issues such as the ones hit when building `nix-build -A pkgsCross.gnu64.boehmgc`, it is not meant to fix all issues with `pkgsCross.gnu64`.
