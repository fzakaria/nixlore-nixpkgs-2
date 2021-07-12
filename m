From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Mon, 12 Jul 2021 00:04:44 +0000
Message-ID: <126141.c877883570@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-877883570
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a workaround by @jonringer
> first
>
> ```
> nix-build '<nixpkgs/nixos>' -A config.system.build.toplevel -I nixos-config=/mnt/etc/nixos/configuration.nix
> ```
>
> let it complete
> and then run `sudo nixos-install`

nice work，when  i install `nixos-plasma5-21.05.1408.9376bf7b342-x86_64-linux` error msg “not found xxx-glbc-2.2.1”.
```
sudo nix-build '<nixpkgs/nixos>' -A config.system.build.toplevel -I nixos-config=/mnt/etc/nixos/configuration.nix

sudo nixos-install

```
is working and installed👍🏻
