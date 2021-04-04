From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libzip: install man-pages and add optionas for three optional dependencies
Date: Sun, 04 Apr 2021 22:25:38 +0000
Message-ID: <118464.c813108518@nixpkgs.nixlore.dev>
In-Reply-To: <118464@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464#issuecomment-813108518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118464` at f8df64c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  56 packages marked as broken and skipped:

- fileshelter
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- hhvm
- libsForQt512.ark
- libsForQt512.baloo
- libsForQt512.baloo-widgets
- libsForQt512.dolphin
- ...

  168 packages skipped due to time constraints:

- adminer
- ahoviewer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- calligra
- cntk
- collectd
- collectd-data
- deadbeef
- ...

  22 packages built successfully:

- ebook_tools
- ideviceinstaller
- idevicerestore
- katago
- katagoCPU
- lib3mf
- libsigrok
- libsigrok-0-3-0
- libsigrok4dsl
- libsigrokdecode
- libzip
- nxpmicro-mfgtools
- php73Extensions.zip
- php74Extensions.zip
- php80Extensions.zip
- python38Packages.r2pipe
- python39Packages.r2pipe
- radare2
- runzip
- sc-im
- sigrok-cli
- tldr

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libzip/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
