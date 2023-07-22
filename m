From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: 0.6.14 -> 0.7.0
Date: Sat, 22 Jul 2023 02:03:09 +0000
Message-ID: <244746.c1646378877@nixpkgs.nixlore.dev>
In-Reply-To: <244746@nixpkgs.nixlore.dev>
References: <244746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244746#issuecomment-1646378877
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know you've only updated the package and swapped out the changelog. But is there any reason this package uses fetchurl and builds with unzip, rather than just using fetchzip?
>
> Is it for the update script to work?

@DAlperin wrote the initial package in #180299 with `fetchurl`, but the update script was added #192265. I think it's probably just what Dov was familiar with at the time. Nonetheless, the way the package is written is known to work, so I don't think it's worth rewriting it using `fetchzip`
