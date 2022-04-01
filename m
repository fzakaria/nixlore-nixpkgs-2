From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [haskell-updates] ghcWithPackages: fix ghclibdir computation with variantSuffix
Date: Fri, 01 Apr 2022 14:25:14 +0000
Message-ID: <166548.c1085970203@nixpkgs.nixlore.dev>
In-Reply-To: <166548@nixpkgs.nixlore.dev>
References: <166548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166548#issuecomment-1085970203
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `datadir`s of packages are a bit iffy, but in the same way as before, would like to look into this as well though.

Edit: We should do it separately, since it would change behavior, it has the potential to break things. The other things we are changing were just broken before!
