From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.displayManager.startx.enable = true; does not work on i686 linux
Date: Tue, 07 Sep 2021 18:15:57 +0000
Message-ID: <136140.c914519831@nixpkgs.nixlore.dev>
In-Reply-To: <136140@nixpkgs.nixlore.dev>
References: <136140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136140#issuecomment-914519831
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[livecd-i686.nix.txt](https://github.com/NixOS/nixpkgs/files/7123553/livecd-i686.nix.txt)
[livecd-packages-common.nix.txt](https://github.com/NixOS/nixpkgs/files/7123554/livecd-packages-common.nix.txt)
[livecd-packages-i686.nix.txt](https://github.com/NixOS/nixpkgs/files/7123555/livecd-packages-i686.nix.txt)
[livecd-packages-x86_64.nix.txt](https://github.com/NixOS/nixpkgs/files/7123556/livecd-packages-x86_64.nix.txt)
[livecd-shared.nix.txt](https://github.com/NixOS/nixpkgs/files/7123557/livecd-shared.nix.txt)
[livecd-x86_64.nix.txt](https://github.com/NixOS/nixpkgs/files/7123558/livecd-x86_64.nix.txt)
```
nix-build '<nixpkgs/nixos>' --no-out-link -A config.system.build.isoImage -I nixos-config=livecd-i686.nix --arg system \"i686-linux\"
```
problem still occurs without apparamor
