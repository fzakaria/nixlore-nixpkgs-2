From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: build process compatibility with 2.101 and 2.102
Date: Mon, 18 Sep 2023 20:10:51 +0000
Message-ID: <222783.c1724298086@nixpkgs.nixlore.dev>
In-Reply-To: <222783@nixpkgs.nixlore.dev>
References: <222783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222783#issuecomment-1724298086
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, OK, then maybe it would make sense to change the configuration so that more people are added as reviewers and can approve?

The thing is, I'm a maintainer too already so I should just have pinged someone with merge rights and there would probably have been no problem since other maintainers didn't veto.

I'm surprised the tests are still passing. I recently ported 2.102.2 from OldDDerivations to [dlang-nix](https://github.com/PetarKirov/dlang-nix/) (that I'm intending to succeed OldDDerivations) and it did require some adaptations before it built.
