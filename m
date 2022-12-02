From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Fri, 02 Dec 2022 20:02:46 +0000
Message-ID: <202658.c1335775620@nixpkgs.nixlore.dev>
In-Reply-To: <202658@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#issuecomment-1335775620
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those are to many options and I am against merging this in the current state.
> 
> I would be fine with having an easier option to overwrite the configureFlags or a very small subset of this.

Certainly, and I would be a much in favour of handling less myself. Unfortunately libint is used in a large variety of variants and we are not the first bitten by it:

https://github.com/evaleev/libint/wiki
https://github.com/evaleev/libint/issues/190

Unfortunately again, it is a quite performance critical part of quantum chemistry.

While there are many options now I've went some way to ensure only reasonable combinations can be specified. Then again I see no harm more options cause to Nixpkgs.

@markuskowa what is your opinion on this?
