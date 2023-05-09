From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.0 -> 2.4.1
Date: Tue, 09 May 2023 18:30:36 +0000
Message-ID: <229168.c1540677971@nixpkgs.nixlore.dev>
In-Reply-To: <229168@nixpkgs.nixlore.dev>
References: <229168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229168#issuecomment-1540677971
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for chiming in and providing the additional context, @rnhmjoj very much appreciated. A patch release seemed innocent at the time and I wasn't aware of the profile changes and their implications for NixOS (praises [sandro](https://dev.gnupg.org/p/sandro/) for their comments over on the [GnuPG issue](https://dev.gnupg.org/rGeae28f1bd4a5632e8f8e85b7248d1c4d4a10a5ed)).

I assumed that any tests are triggered from changes in PRs and would catch breaking changes, this does not seem to be the case. Where would I need to look to see if nixpkgs changes from a PR break NixOS related tests?
