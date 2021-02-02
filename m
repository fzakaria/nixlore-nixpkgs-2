From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Tue, 02 Feb 2021 10:58:18 +0000
Message-ID: <106988.c771552800@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-771552800
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using https://github.com/Mic92/nixos-shell, when I add the line `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` to [vm.nix](https://github.com/Mic92/nixos-shell/blob/93df1dde693635f2573d584c001cc454dd983a1d/examples/vm.nix) and run (using [this](https://github.com/NixOS/nixpkgs/pull/106988/commits/9e403b19a1444b373874b6e9efdd728613c6badc) commit):
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9e403b19a1444b373874b6e9efdd728613c6badc.tar.gz make test
```
I get
>rm: cannot remove '/nix/store/60nv5372byadkkwkwvdimmzn4jm9r3d4-qemu-5.2.0/share/applications/qemu.desktop': No such file or directory
[log file](https://gist.githubusercontent.com/573/0f3e1f4c80183da5f6fd7a034d20a6a5/raw/2d4d80f4abb3fd68aa7ce338b4cbc11417fa4db2/rfhpc57x4qlf5scnnkg4iq6xkjvaby5z-qemu-5.2.0.drv.log)
