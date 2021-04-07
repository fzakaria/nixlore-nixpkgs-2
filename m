From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Wed, 07 Apr 2021 22:56:40 +0000
Message-ID: <106587.c815313338@nixpkgs.nixlore.dev>
In-Reply-To: <106587@nixpkgs.nixlore.dev>
References: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587#issuecomment-815313338
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this on x86_64:

```
# nix build -L --rebuild '/nix/store/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv'
error: derivation '/nix/store/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv' may not be deterministic: output '/nix/store/6gmh9jq83v6fh2l0rqg937w9fxjzac7r-isl-0.20' differs
```
