From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.1.9 -> 0.1.10
Date: Mon, 21 Aug 2023 07:10:14 +0000
Message-ID: <250385.c1685773089@nixpkgs.nixlore.dev>
In-Reply-To: <250385@nixpkgs.nixlore.dev>
References: <250385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250385#issuecomment-1685773089
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 packages built:
veilid veilid.dev veilid.lib

Result of `nixpkgs-review pr 250385` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- veilid
- veilid.dev
- veilid.lib

From `CHANGELOG.md`:

> Changes in Veilid 0.1.10
>
> BREAKING CHANGE: ALL MUST UPDATE
>
> VLD0 now adds a BLAKE3 hash round on the DH output to further separate it from the raw key exchange
> Bootstraps are fixed now due to DH issue
>
> Windows crate update caused build and nul termination issues for DNS resolver
> Fix for network key on the veilid-server command line
> Strict verification for Ed25519 enabled
> Domain separation for VLD0 signing and crypt
