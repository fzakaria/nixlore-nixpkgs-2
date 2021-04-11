From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.PyF: un mark as broken
Date: Sun, 11 Apr 2021 12:49:23 +0000
Message-ID: <119130.c817302721@nixpkgs.nixlore.dev>
In-Reply-To: <119130@nixpkgs.nixlore.dev>
References: <119130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119130#issuecomment-817302721
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this up!

> notifying package author / maintainer that their package is broken?

You can add yourself as a maintainer for packages in `configuration-hackage2nix.yaml`. This will at least let ppl now who to ping in GitHub issues. You can also get notifications from Hydra then (as far as I know), but it won't notify you about your package being marked as broken unfortunately.

> automatically purging the list of broken packages?

This is probably very time consuming as it'd require a lot of building, but is probably something we should invest more time and effort in. I was meaning to check where we're at currently and tracking the haskellPackages size to broken packages size ratio over time.
