From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] haskellPackages: update stackage and hackage
Date: Wed, 06 Sep 2023 15:19:21 +0000
Message-ID: <249708.c1708587930@nixpkgs.nixlore.dev>
In-Reply-To: <249708@nixpkgs.nixlore.dev>
References: <249708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249708#issuecomment-1708587930
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, 6 Sep 2023, Ben Orchard wrote:

> My strongweak package is failing on x86_64 Darwin due an iconv linking 
> error. A quick Google shows that this is a well-known issue. I'm not 
> sure how to resolve (& don't own an x86_64 Darwin system). I don't know 
> why it even gets included in the linking.

Same here for midi-music-box and iconv error in diagrams-core.
