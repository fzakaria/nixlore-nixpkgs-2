From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Fri, 19 Aug 2022 20:59:55 +0000
Message-ID: <181972.c1221088544@nixpkgs.nixlore.dev>
In-Reply-To: <181972@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#issuecomment-1221088544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also could you explain the difference between propagating and overwriting?

If the packages we inject another version of a dependency have that dependency in propagatedBuildInputs we run into problems. It does not matter if they end up there with an overwrite or extra package, the outcome is the same if they end up in a python environment with the newer version.

> Should these packages be marked as broken and `scikitimage_0_18` dropped?

I am not sure how important those packages are.
