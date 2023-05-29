From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.clion - hash mismatch
Date: Mon, 29 May 2023 04:03:20 +0000
Message-ID: <234716.c1566489708@nixpkgs.nixlore.dev>
In-Reply-To: <234716@nixpkgs.nixlore.dev>
References: <234716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234716#issuecomment-1566489708
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No hash mismatch from my side; pinging @NixOS/security.

```
IXPKGS_ALLOW_UNFREE=1 nix-build -A jetbrains.clion
these 3 derivations will be built:
  /nix/store/bd4biwm004sgpal5mynqkp033zbn6mzx-CLion-2023.1.3.tar.gz.drv
  /nix/store/kfif0n37a7rl9lxzy1iq1x8alrw23iy8-clion.desktop.drv
  /nix/store/2jbk3i82cjhjplwrs5d5wlggq0grn73y-clion-2023.1.3.drv
these 7 paths will be fetched (92.43 MiB download, 653.31 MiB unpacked):
  /nix/store/1xhmgh7s5qjf585mjyydc5r1z6z9w8ad-python3.10-pyelftools-0.29
  /nix/store/2gr9j2z98fdq86jgb5z6pw9sbq7ig9j0-gdb-13.1
  /nix/store/7hvrbijmx8sqmf1mw3nvrw9rdnw0lgya-auto-patchelf-hook
  /nix/store/8za6hjpldqw0kl58wdym7ss2c8rkn5jk-libxcrypt-4.4.33
  /nix/store/mn1khbbdqrf8dyj7293qja9h11wssj4s-source-highlight-3.1.9
  /nix/store/rdfhcayh6d1932n54fmiyi2p5zml5ak3-python3-3.10.11-env
  /nix/store/rzfmjlgvj2skxypv1wswnc690mhha172-libipt-2.0.5
copying path '/nix/store/8za6hjpldqw0kl58wdym7ss2c8rkn5jk-libxcrypt-4.4.33' from 'https://cache.nixos.org'...
building '/nix/store/kfif0n37a7rl9lxzy1iq1x8alrw23iy8-clion.desktop.drv'...
copying path '/nix/store/rzfmjlgvj2skxypv1wswnc690mhha172-libipt-2.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/1xhmgh7s5qjf585mjyydc5r1z6z9w8ad-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/mn1khbbdqrf8dyj7293qja9h11wssj4s-source-highlight-3.1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/rdfhcayh6d1932n54fmiyi2p5zml5ak3-python3-3.10.11-env' from 'https://cache.nixos.org'...
copying path '/nix/store/2gr9j2z98fdq86jgb5z6pw9sbq7ig9j0-gdb-13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7hvrbijmx8sqmf1mw3nvrw9rdnw0lgya-auto-patchelf-hook' from 'https://cache.nixos.org'...
building '/nix/store/bd4biwm004sgpal5mynqkp033zbn6mzx-CLion-2023.1.3.tar.gz.drv'...

trying https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   138  100   138    0     0    183      0 --:--:-- --:--:-- --:--:--   183
100  818M  100  818M    0     0  47.3M      0  0:00:17  0:00:17 --:--:-- 49.2M
building '/nix/store/2jbk3i82cjhjplwrs5d5wlggq0grn73y-clion-2023.1.3.drv'...
unpacking sources
unpacking source archive /nix/store/ngriqgqqi0a0rm0zp5497l4ws5fspyfj-CLion-2023.1.3.tar.gz
source root is clion-2023.1.3
patching sources
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/632sanh10gndnbiiz2nbdvjd590cc1dg-clion-2023.1.3
```
