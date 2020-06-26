From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] Update Haskell package set to LTS 16.2 (plus other fixes)
Date: Fri, 26 Jun 2020 17:54:43 +0000
Message-ID: <91474.c650314858@nixpkgs.nixlore.dev>
In-Reply-To: <91474@nixpkgs.nixlore.dev>
References: <91474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91474#issuecomment-650314858
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorki,

> When testing updates with `hackage2nix` it seems to add `ConcurrentUtils` which depends on `assert` package and we get: [...]

I added a work-around for that a while ago: https://github.com/NixOS/cabal2nix/commit/b7c82dbe6d2bb571c92771385bdee6451b087b0f. It's not pretty, but it gets the job done.
