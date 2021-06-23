From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade mint from 0.11.0 to 0.12.0
Date: Wed, 23 Jun 2021 20:13:14 +0000
Message-ID: <119348.c867126708@nixpkgs.nixlore.dev>
In-Reply-To: <119348@nixpkgs.nixlore.dev>
References: <119348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119348#issuecomment-867126708
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg No worries!

I was able to get up to running the nix-shell that @Artturin  suggested but I get the following error:

```
Unsupported shard.lock. It was likely generated from a newer version of Shards.
builder for '/nix/store/hm8hp83xi7m852wq9aziydx5y12n5fsy-crystal2nix-0.1.0.drv' failed with exit code 1
error: build of '/nix/store/hm8hp83xi7m852wq9aziydx5y12n5fsy-crystal2nix-0.1.0.drv' failed
```

I then tried installing crystal2nix 0.1.1 from `nixos-unstable-small` and I get the following error:

`ERROR: shard.lock not found`

Any suggestions of what I should try next?
