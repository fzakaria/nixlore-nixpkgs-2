From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpyro: 0.12.1 -> 0.13.0
Date: Sun, 27 Aug 2023 13:01:23 +0000
Message-ID: <250559.c1694663251@nixpkgs.nixlore.dev>
In-Reply-To: <250559@nixpkgs.nixlore.dev>
References: <250559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250559#issuecomment-1694663251
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff LGTM happy to merge once `disabled` is updated and nixpkgs-review comes back clean

I checked by manually commenting `tensorflow-probabilities` from the `nativeCheckInputs` and, apart from the failed tests due to the latter missing, `numpyro` builds fine.

So we can go on and merge this PR I guess.
