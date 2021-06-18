From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: add useful patch for nixos manual transformation to CommonMark
Date: Fri, 18 Jun 2021 21:52:25 +0000
Message-ID: <127391.c864291703@nixpkgs.nixlore.dev>
In-Reply-To: <127391@nixpkgs.nixlore.dev>
References: <127391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127391#issuecomment-864291703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea applying a patch that hasn't even been reviewed yet by upstream that changes behavior. If it gets merged, I think fast tracking it from 2.15 (?) seems reasonable.

Also please target `haskell-updates` due to the amount of (haskell) rebuilds.
