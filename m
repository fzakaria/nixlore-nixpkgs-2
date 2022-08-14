From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: itch: build failure on linux.
Date: Sun, 14 Aug 2022 16:19:05 +0000
Message-ID: <184353.c1214409387@nixpkgs.nixlore.dev>
In-Reply-To: <184353@nixpkgs.nixlore.dev>
References: <184353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184353#issuecomment-1214409387
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My own experience with installing itch on nixos(as part of a flake):
```
[...]
error: hash mismatch in fixed-output derivation '/nix/store/x3s7kicz1advc84rby53jxn3z4p00cx1-source.drv':
         specified: sha256-1L6STTBHA9xL9IaERaH2OTvurTSng1D+P3KoW0ucEJc=
            got:    sha256-DZBmf8fe0zw5uiQjNKXw8g/vU2hjNDa87z/7XuhyXog=
[2/0/29 built (1 failed), 5/12/48 copied (41.5/220.1 MiB), 8.8/60.8 MiB DL] building source: removing `.git'...direnv: ([/nix/store/k52ympq70n0riz0hwdrqcq1p07aj3sf9-direnv-2.31.0/bin/direnv export fish]) is taking a while to execute. Use CTRL-C to give up.
error: 1 dependencies of derivation '/nix/store/3brr6fnhimhgxr47dh55ipkb75zghfcp-itch-25.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wz5z89qfj8nv0lv94dydn9wk7fbvqrx-nix-shell-env.drv' failed to build
[...]
```
