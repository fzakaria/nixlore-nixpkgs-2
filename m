From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 12:00:13 +0000
Message-ID: <122705.c839713546@nixpkgs.nixlore.dev>
In-Reply-To: <122705@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#issuecomment-839713546
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO that is too careless an approach. People use taffybar as part of their desktop setup and as far as I am aware it is not part of any test which controls the `unstable` channel. Thus we risk breaking downstream user's machines via channel updates if we adopt such a carefree well-it-doesn't-have-a-maintainer approach.

Well, I didn‘t know that. That’s my point. I have no clue how many users taffybar has. I have heard about maybe 3. The point about maintained+mergeable jobs is that I don‘t have to make these judgement calls. If taffybar is that essential it should at least have a maintainer.
(I am pretty certain that peti didn‘t watch out for breaking taffybar.)

> I'm more comfortable with breaking development tools and library dependencies, but I feel like we should invest extra time in keeping user-facing derivations working. The channel may be called `unstable`, but that doesn't mean we shouldn't care about breaking stuff.

In general I totally agree.
