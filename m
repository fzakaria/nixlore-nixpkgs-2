From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.4.1 -> 20.5.1
Date: Wed, 14 Apr 2021 20:40:23 +0000
Message-ID: <116190.c819817301@nixpkgs.nixlore.dev>
In-Reply-To: <116190@nixpkgs.nixlore.dev>
References: <116190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116190#issuecomment-819817301
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric  Judging from the below facts, I'm guessing this is a nixpkgs-review thing.

1. No packages are actually reported as failing to build
2. The name of the failing derivation is `env` and doesn't seem to match a Nixpkgs package
3. There's no obvious connection between the error message and intel-media-sdk

If you haven't GC-ed the Nix store yet, would you mind checking this out to see if it's there are any problems with merging?

> For full logs, run 'nix log /nix/store/m99wh39ksjxnsg8xzp8p2zxp07g7qrsk-env.drv'
