From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86videoamdgpu: 21.0.0 -> 23.0.0
Date: Sun, 26 Feb 2023 13:49:33 +0000
Message-ID: <218433.c1445366712@nixpkgs.nixlore.dev>
In-Reply-To: <218433@nixpkgs.nixlore.dev>
References: <218433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218433#issuecomment-1445366712
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, e.g. switch to this commit?

Usable git reference is e.g. `git fetch origin refs/pull/218433/head`
If you're using non-flake: `nixos-rebuild -I nixpkgs=path/to/nixpkgs/repo switch`

EDIT: actually it should even work with stuff like
```
nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/archive/2faf6b3.tar.gz switch
```
