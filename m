From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] autoconf: 2.70 -> 2.71
Date: Wed, 05 May 2021 10:44:42 +0000
Message-ID: <111431.c832591569@nixpkgs.nixlore.dev>
In-Reply-To: <111431@nixpkgs.nixlore.dev>
References: <111431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111431#issuecomment-832591569
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, lots of random failures and timeouts, but after some restarts it's clearing up.  Overall it looks good to me.
- `ghcHEAD` variants are half a year old and apparently just need to be updated: https://gitlab.haskell.org/ghc/ghc/-/issues/19655#note_345257

In any case, particular packages should be able to just switch to older autoconf anytime later.  So I'm for merging to `staging`, meaning it will hopefully get into 21.05, too.
