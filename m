From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cypari2, cysignals: updates
Date: Sun, 21 Mar 2021 15:05:28 +0000
Message-ID: <117123.c803599283@nixpkgs.nixlore.dev>
In-Reply-To: <117123@nixpkgs.nixlore.dev>
References: <117123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117123#issuecomment-803599283
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117123` at 305874ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.cypari2 <https://gist.github.com/9ef6430e37141aad2ef4581f3152a385>
- python38Packages.cysignals <https://gist.github.com/5ee568b2cca480f5a8534617ef34e1d2>
- python38Packages.fpylll <https://gist.github.com/a1c70a2b06f546083ae82c01ac316ec2>
- python38Packages.pplpy <https://gist.github.com/5a9a896318c77928b70f61e5021c7800>
- python39Packages.cypari2 <https://gist.github.com/cad6ab6ca90c7fd764dcc7b1a951d8ce>
- python39Packages.cysignals <https://gist.github.com/44cbe50ad9cb327ce4d0522e473e94e8>
- python39Packages.fpylll <https://gist.github.com/41d8eb09a60a122aac1218b409f42830>
- python39Packages.pplpy <https://gist.github.com/ddae455d3c6be58b01b8136a950697cc>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cypari2/default.nix:62:5:
```
   |
62 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cysignals/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 117123` at 305874ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  8 packages built successfully:

- python38Packages.cypari2 <https://gist.github.com/60702391814010ef9b1d768e7ee3e4c8>
- python38Packages.cysignals <https://gist.github.com/c9ae966ceca8b195a284d109f386bc25>
- python38Packages.fpylll <https://gist.github.com/e11ea1431c87e6c735c351e3b701472e>
- python38Packages.pplpy <https://gist.github.com/bf4687fd4760092bedcbd52a8e1a8d64>
- python39Packages.cypari2 <https://gist.github.com/915d5dca4464c7e7333cf7fd1ae949bc>
- python39Packages.cysignals <https://gist.github.com/2fb06ab6efcacd2ffa38a6f426e5c5fc>
- python39Packages.fpylll <https://gist.github.com/59ddd59f2e9c11e76d7deefc89d9fbbe>
- python39Packages.pplpy <https://gist.github.com/e7c84190a0598c72577be88fe6c00460>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cypari2/default.nix:62:5:
```
   |
62 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cysignals/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
