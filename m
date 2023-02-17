From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-02-15
Date: Fri, 17 Feb 2023 07:24:48 +0000
Message-ID: <216499.c1434222307@nixpkgs.nixlore.dev>
In-Reply-To: <216499@nixpkgs.nixlore.dev>
References: <216499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216499#issuecomment-1434222307
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mass breakages (will be edited in future):
- [x] `python3Packages.aiohttp` fail tests
  On `*-linux` at least.  [aarch64 log](https://hydra.nixos.org/log/sgg5yj8nlyy46qghd03ysymnm7473pwl-python3.10-aiohttp-3.8.3.drv); I did x86_64 locally with the same three tests reported.
  https://github.com/NixOS/nixpkgs/pull/216499/commits/720a248b4479e7748e942fe1b28d3684bd5baaff
- [x] `libdeflate` on `x86_64-darwin` (only)
  https://github.com/NixOS/nixpkgs/pull/216181#issuecomment-1435510711
  #217067
- [x] `ruby_3_0` on `*-darwin` (only)
  [aarch64](https://hydra.nixos.org/build/209780455), same for x86_64 locally.
  #217024
- [x] `ibus` (linux)
  https://hydra.nixos.org/build/209900957  https://hydra.nixos.org/build/209896970
  maintainers: @ttuegel @yanalunaterra
