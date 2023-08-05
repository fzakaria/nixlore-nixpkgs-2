From: "janvotava" <janvotava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: add update script
Date: Sat, 05 Aug 2023 04:18:10 +0000
Message-ID: <245835.c1666382245@nixpkgs.nixlore.dev>
In-Reply-To: <245835@nixpkgs.nixlore.dev>
References: <245835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245835#issuecomment-1666382245
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed fix: added missing `--unpack` to prefetch.

This PR can be tested by running

```bash
nix-shell maintainers/scripts/update.nix --argstr maintainer votava --argstr commit true
```

I'm not sure what's the correct idiomatic way - for example if I should skip the version check at https://github.com/NixOS/nixpkgs/pull/245835/commits/3998991149f4983fe25dc5312a8648c3d1e259fe#diff-7549645b39d9f017ac7c25df41279402c040fcec6091f2cf8fb8810efa6e362fR11-R16
