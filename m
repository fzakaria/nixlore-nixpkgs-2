From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting GhcLibWays: command not found when crossbuilding a haskell package
Date: Fri, 14 Aug 2020 23:17:38 +0000
Message-ID: <94649.c674307747@nixpkgs.nixlore.dev>
In-Reply-To: <94649@nixpkgs.nixlore.dev>
References: <94649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94649#issuecomment-674307747
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so do I understand this correctly:

ghc-8.8.4 is broken on aarch64?

And the build error is this:
```
configuring
/nix/store/iccnwksp0hfffsv3x7qcf73f043b4znq-stdenv-linux/setup: line 106: GhcLibWays: command not found
builder for '/nix/store/2wmkbb4vb1k1cqzaazbwvpnnikwg7n8n-ghc-8.8.4.drv' failed with exit code 127
```

We should first figure out, if ghc 8.8.4 is really broken on aarch64 right now.

I sadly have no experience with aarch64 at all.

If someone more experienced could enlighten me on how/where we have tests for this, that would be great. Do we build aarch64 on hydra?

/cc @cdepillabout

Maybe we picked a bad commit in neuron?
