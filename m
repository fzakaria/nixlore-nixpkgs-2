From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.4 -> 2.1.5
Date: Fri, 24 Jun 2022 04:55:00 +0000
Message-ID: <178632.c1165194964@nixpkgs.nixlore.dev>
In-Reply-To: <178632@nixpkgs.nixlore.dev>
References: <178632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178632#issuecomment-1165194964
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately `nixosTests.zfs` (still is broken due to an unrelated issue):
> 
> ```
> machine # building the configuration in /mnt/etc/nixos/configuration.nix...
> machine # error:
> machine #        Failed assertions:
> machine #        - Your system configures nixpkgs with the platform parameter:
> machine #        nixpkgs.hostPlatform, with values defined in:
> machine #          - /mnt/etc/nixos/hardware-configuration.nix
> machine # 
> machine #        However, it also defines the legacy options:
> machine #        nixpkgs.system, with values defined in:
> machine #          - /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/lib/eval-config.nix
> machine # 
> machine #        For a future proof system configuration, we recommend to remove
> machine #        the legacy definitions.
> machine # (use '--show-trace' to show detailed location information)
> ```
> 
> I successfully ran `nixosTests.sanoid` though.

??????
I ran it and it was working before I had to rebase, did this issue happen after?
