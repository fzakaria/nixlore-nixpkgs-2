From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Tue, 04 Jan 2022 21:26:31 +0000
Message-ID: <144811.c1005182388@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-1005182388
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is what resolves `~/code/nixcfg` into `path:$HOME/code/nixcfg?narHash=blahblahblah`, do we need this?
> 
> https://github.com/NixOS/nixpkgs/blob/b67e752c29f18a0ca5534a07661366d6a2c2e649/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L345-L347
> 
> removing these lines fixes the issue for me

Opened another PR with this fix: https://github.com/NixOS/nixpkgs/pull/153515
