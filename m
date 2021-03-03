From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdsk: 1.5.14 -> 1.5.15
Date: Wed, 03 Mar 2021 18:30:19 +0000
Message-ID: <115007.c789959807@nixpkgs.nixlore.dev>
In-Reply-To: <115007@nixpkgs.nixlore.dev>
References: <115007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115007#issuecomment-789959807
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115007` at e3f74eaf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libdsk <https://gist.github.com/77c5c8beb0221c91a4bac4281a0bf0c7>
- xcpc <https://gist.github.com/455698f51e1652f4d4d669406676c04c>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/emulators/libdsk/default.nix:16:5:
```
   |
16 |     maintainers = [ ];
   |     ^
```
