From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 11:45:16 +0000
Message-ID: <122705.c839705262@nixpkgs.nixlore.dev>
In-Reply-To: <122705@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#issuecomment-839705262
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it? I knew that taffybar was broken. I even opened an issue. But taffybar does not have a maintainer. So I didn‘t care very much. Before we put stuff in mergeable we should find maintainers for those packages.

IMO that is too careless an approach. People use taffybar as part of their desktop setup and as far as I am aware it is not part of any test which controls the `unstable` channel. Thus we risk breaking downstream user's machines via channel updates if we adopt such a carefree well-it-doesn't-have-a-maintainer approach.

I'm more comfortable with breaking development tools and library dependencies, but I feel like we should invest extra time in keeping user-facing derivations working. The channel may be called `unstable`, but that doesn't mean we shouldn't care about breaking stuff.
