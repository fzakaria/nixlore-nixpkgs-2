From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make versionned llvm packages discoverable
Date: Sat, 27 Mar 2021 17:54:08 +0000
Message-ID: <115288.c808769625@nixpkgs.nixlore.dev>
In-Reply-To: <115288@nixpkgs.nixlore.dev>
References: <115288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115288#issuecomment-808769625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-manpages-6.0.1

```
       > error: file 'nar/8l06r8fhhwqq4j4207gdabz4a6xdzl9x.nar' does not exist in binary cache 'http://martha:5000'
       > copying path '/nix/store/8l06r8fhhwqq4j4207gdabz4a6xdzl9x-python3.8-Jinja2-2.11.3' from 'http://rose:5000'...
       > error: file 'nar/8l06r8fhhwqq4j4207gdabz4a6xdzl9x.nar' does not exist in binary cache 'http://rose:5000'
       > copying path '/nix/store/8l06r8fhhwqq4j4207gdabz4a6xdzl9x-python3.8-Jinja2-2.11.3' from 'https://cache.nixos.org'...
       > copying path '/nix/store/15vj66y5rr0i18kb42cnrbvzkzmqzdrg-python3.8-sphinx-3.3.1' from 'http://martha:5000'...
       > error: file 'nar/15vj66y5rr0i18kb42cnrbvzkzmqzdrg.nar' does not exist in binary cache 'http://martha:5000'
       > copying path '/nix/store/15vj66y5rr0i18kb42cnrbvzkzmqzdrg-python3.8-sphinx-3.3.1' from 'http://rose:5000'...
       > error: file 'nar/15vj66y5rr0i18kb42cnrbvzkzmqzdrg.nar' does not exist in binary cache 'http://rose:5000'
       > copying path '/nix/store/15vj66y5rr0i18kb42cnrbvzkzmqzdrg-python3.8-sphinx-3.3.1' from 'https://cache.nixos.org'...
       > unpacking sources
       > unpacking source archive /nix/store/krj09whwsicv5hqnzi1qf44r78428h2f-llvm-6.0.1.src.tar.xz
       > patching sources
       > applying patch /nix/store/2qvdvdxwglpgdg7rgss18y02d1pl4k3q-737553be0c9c25c497b45a241689994f177d5a5d.patch
       > patching file test/lit.cfg.py
       > Hunk #1 succeeded at 207 (offset -32 lines).
       > patching file test/tools/gold/X86/Inputs/common.ll
       > patching file test/tools/gold/X86/Inputs/common2.ll
       > patching file test/tools/gold/X86/Inputs/common3.ll
       > patching file test/tools/gold/X86/Inputs/drop-linkage.ll
       > patching file test/tools/gold/X86/common.ll
       > patching file test/tools/gold/X86/drop-linkage.ll
       > patching file test/tools/gold/X86/thinlto_archive.ll
       > applying patch /nix/store/d8n9v7h2lx6yg0gpxhd0kim6mq3j07iq-1c0dd31a7837c3e2f1c4ac14e4d5ac640688bd1f.patch
       > patching file test/tools/gold/X86/common.ll
       > substituteStream(): ERROR: variable $lib is unset
       For full logs, run 'nix log /nix/store/fx83wj68mij9492d8xp4agycsimnax4y-llvm-manpages-6.0.1.drv'
```
