From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Sat, 22 Jul 2023 03:37:46 +0000
Message-ID: <231118.c1646444410@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1646444410
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not looked at the implementation details, but the cause is the torch version.
I tested with an Ubuntu container, and the same error occurred with `torch == 2.0.1` but not with `torch == 1.13.1`.

The README mentions the [torch>=2 feature](https://github.com/jmschrei/pomegranate#torchcompile), so I guess it is some bug, not unsupported.
