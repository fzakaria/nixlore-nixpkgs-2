From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Port meson projects away from buildRustPackage
Date: Sun, 14 Mar 2021 16:10:26 +0000
Message-ID: <116324.c798933616@nixpkgs.nixlore.dev>
In-Reply-To: <116324@nixpkgs.nixlore.dev>
References: <116324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116324#issuecomment-798933616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116324` at c8728f39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fractal <https://gist.github.com/878a9da87c17341a43a1f986fda65ae4>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/fractal/default.nix:91:5:
```
   |
91 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/instant-messengers/fractal/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
