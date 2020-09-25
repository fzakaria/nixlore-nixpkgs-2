From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dstask: 0.20 -> 0.21
Date: Fri, 25 Sep 2020 06:11:43 +0000
Message-ID: <98712.r496134360@nixpkgs.nixlore.dev>
In-Reply-To: <98712@nixpkgs.nixlore.dev>
References: <98712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98712#pullrequestreview-496134360
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tested by downloading with
```
nix-store -r /nix/store/z5frmmwjnbf3a1vxw2dxwaln6v0dwdyi-dstask-0.21 \
  --option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
  --option trusted-public-keys '
  nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```
and playing around with it. Works as expected.

Reviewed-by: stianlagstad <stianlagstad@users.noreply.github.com>
