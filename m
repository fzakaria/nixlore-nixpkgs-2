From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 06 Oct 2023 16:59:31 +0000
Message-ID: <216245.c1751112353@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1751112353
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check whether that's the case? You can launch a `nix repl` and do the following:
>
> ```nix
> nix-repl> :lf path/to/your/config
> nix-repl> nixosConfigurations.<HOSTNAME>.config.boot.kernelModules
> ```
Here ya go
```
nix-repl> :lf /home/novaviper/Documents/NixConfig
Added 20 variables.
nix-repl> nixosConfigurations.yoganova.config.boot.kernelModules
[ "tcp_bbr" "kvm-intel" "bridge" "macvlan" "tap" "tun" "cpufreq_powersave" "loop" "atkbd" "ctr" "uinput" ]
```
