From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nixOS from a `flake.nix` without a `configuration.nix`
Date: Sat, 13 Aug 2022 09:37:33 +0000
Message-ID: <186283.c1214100985@nixpkgs.nixlore.dev>
In-Reply-To: <186283@nixpkgs.nixlore.dev>
References: <186283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186283#issuecomment-1214100985
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `copySystemConfiguration` was the issue!

```
/etc/nixos $ sudo nixos-rebuild switch --impure
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for ryan...
setting up tmpfiles
```

Thanks again :)
