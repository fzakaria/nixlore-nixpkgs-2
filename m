From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.10.5 -> 8.10.6
Date: Sat, 27 Mar 2021 23:44:19 +0000
Message-ID: <117850.c808818480@nixpkgs.nixlore.dev>
In-Reply-To: <117850@nixpkgs.nixlore.dev>
References: <117850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117850#issuecomment-808818480
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117850` at f08d6a33 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- photoflow

  5 packages built successfully:

- imgproxy
- nip2
- python38Packages.pyvips
- python39Packages.pyvips
- vips

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/graphics/vips/default.nix:21:3:
```
   |
21 | , fetchpatch
   |   ^
```
--------

Result of `nixpkgs-review pr 117850` at f08d6a33 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- imgproxy
- joplin
- nip2
- photoflow
- python38Packages.pyvips
- python39Packages.pyvips
- rubyPackages.ruby-vips (rubyPackages_2_6.ruby-vips)
- rubyPackages_2_7.ruby-vips
- rubyPackages_3_0.ruby-vips
- vips

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/graphics/vips/default.nix:21:3:
```
   |
21 | , fetchpatch
   |   ^
```
