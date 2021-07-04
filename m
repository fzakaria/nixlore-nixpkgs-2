From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Sun, 04 Jul 2021 13:30:01 +0000
Message-ID: <129179.c873591228@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873591228
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 of the breakages (`home-assistant`, `nixos-install-tools` and Python 3.8 and 3.9 versions of `intake`) reported by my `nixpkgs-review pr 129179` run (https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873531998) seem to be caused by the change at hand: [...]

Hmm ... when I try to build them manually with
```bash
nix build -f . home-assistant
nix build -f . nixos-install-tools
nix build -f . python38Packages.intake
nix build -f . python39Packages.intake
```
on 47cd2dc73941a383bebdd2438e6a5bc6fdecaa72 (this PR's revision) those builds _succeed_. Maybe those build errors are nondeterministic / intermittent or for some reason specific to `nixpkgs-review`?
