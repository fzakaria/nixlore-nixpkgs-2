From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Sat, 22 May 2021 11:44:13 +0000
Message-ID: <123900.c846396338@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-846396338
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Anton, welcome to nixpkgs! 🙂 

There's a convention here for commit messages / PR titles... in this case they should say `pulumi-bin: 3.1.0 -> 3.3.0`, can you change it please?

BTW I'm getting hash mismatches on NixOS x86_64 e.g.

```
hash mismatch in fixed-output derivation '/nix/store/lgcklqyad6nwbk43fczkb6syjymdrksv-pulumi-v3.3.0-linux-x64.tar.gz':
  wanted: sha256:0kcq7zwgbp465lx7p80l5xc50xdmydq32djzis0973hxlkgliiq6
  got:    sha256:1n3gyhrnmg9rl0hif83cw6cmfl733rw83ghpy1m5vz42h5qcxb2q
```

Try using [nix-prefetch-url](https://nixos.org/manual/nix/unstable/command-ref/nix-prefetch-url.html) to get the correct hashes.
