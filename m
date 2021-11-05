From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 05 Nov 2021 08:57:52 +0000
Message-ID: <144627.c961725853@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-961725853
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we search jobs based on package maintainers? I'd like to quickly check the ones I am maintainer of.

This snippet might be what you are looking for:
`nix-shell maintainers/scripts/check-hydra-by-maintainer.nix --argstr maintainer dramaturg`

There is also another script to run a build of all your packages:
`nix-build maintainers/scripts/build.nix --argstr maintainer dramaturg`
