From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.cabal-install: Fix build for 3.4.0.0
Date: Fri, 26 Feb 2021 15:28:27 +0000
Message-ID: <114469.r599683567@nixpkgs.nixlore.dev>
In-Reply-To: <114469@nixpkgs.nixlore.dev>
References: <114469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114469#pullrequestreview-599683567
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, built on `x86_64-linux`.

What we might need to weary of is that 3.4.0.0 removed the `v1-sdist` and `sandbox` commands, I guess we'll have to see whether this causes problems elsewhere? At least no build should depend on these commands.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
