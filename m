From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-experimental, factorio-headless-experimental: 1.0.0 -> 1.1.0
Date: Tue, 24 Nov 2020 00:42:27 +0000
Message-ID: <104725.c732509317@nixpkgs.nixlore.dev>
In-Reply-To: <104725@nixpkgs.nixlore.dev>
References: <104725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104725#issuecomment-732509317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/ivipxraqpw38zqsqskqcs5fwb10lf4x2-factorio_alpha_x64-1.1.0.tar.xz':
  wanted: sha256:0n00nbh44nyf485jys6pkga3pb9j4zywk0liq6jq99pil6z7na3y
  got:    sha256:0dxi6my1xhwr9178pj13axzhvvn1yc053kc1halc9pl5iqlanipq
cannot build derivation '/nix/store/wpv10mgpja7sdrw3q66h7mpjawcr1yzp-factorio-alpha-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0gck6pw770kq1j0j7wg0xdw4xg3554r-env.drv': 1 dependencies couldn't be built
```

Did they already do the reupload for the failed update package?

Anyway. The factory must grow.

Edit: or this package is not idiot proof. I did not provide any credentials because I am lazy and headless should work without in nixpkgs-review.
