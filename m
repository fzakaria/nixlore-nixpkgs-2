From: "pxp9" <pxp9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not Uninstall Gnome-Tour
Date: Tue, 12 Jul 2022 10:33:20 +0000
Message-ID: <180503.c1181596693@nixpkgs.nixlore.dev>
In-Reply-To: <180503@nixpkgs.nixlore.dev>
References: <180503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180503#issuecomment-1181596693
X-GitHub-Login: pxp9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After waiting for being in Nixos 22.05,
Writing this in configuration.nix
```nix
environment.gnome.excludePackages = with pkgs; [
gnome-tour
];
```
And executing.
```bash
sudo nixos-rebuild switch --upgrade
```
That deleted Gnome-tour from my system.
Thank you for your support.

@bobby285271 
@zendo
