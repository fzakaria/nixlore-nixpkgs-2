From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: allow passing flags to the test suite(s)
Date: Wed, 09 Jun 2021 22:41:15 +0000
Message-ID: <126364.c858148056@nixpkgs.nixlore.dev>
In-Reply-To: <126364@nixpkgs.nixlore.dev>
References: <126364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126364#issuecomment-858148056
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ll have to trust your bash magic here. But I don‘t see anything wrong with this.

I'm fairly confident it's fine. It is mostly based on what `pkgs/stdenv/generic/setup.sh` is doing. I've also tried some alternatives to this approach, but this seems to be by far the best as it adds the ability to use `checkFlags` and `checkFlagsArray` as a raw way to pass flags to `./Setup test`.

We may need to wait with merging until your 2 weeks though as we are kind of starved for builds, it seems.
