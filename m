From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncompress: split "name" in "pname" and "version"
Date: Thu, 18 Feb 2021 18:58:57 +0000
Message-ID: <113626.c781565594@nixpkgs.nixlore.dev>
In-Reply-To: <113626@nixpkgs.nixlore.dev>
References: <113626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113626#issuecomment-781565594
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113626` at 2be7907c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- ncompress <https://gist.github.com/53880433239c8c1fec5787c5ab3c47f0>
- python37Packages.binwalk <https://gist.github.com/a19e79f48f6e5790b04729e8cd2d59a9>
- python37Packages.binwalk-full <https://gist.github.com/b4cc4895832b647bbd8ed46c84280941>
- python38Packages.binwalk <https://gist.github.com/da5db42b17d1494d2a2abc2cb10b92d4>
- python38Packages.binwalk-full <https://gist.github.com/228e7f3467eb45bcdbb79b587edd02c0>
- python39Packages.binwalk <https://gist.github.com/b8c808b1866dea167786e9f879c8f78d>
- python39Packages.binwalk-full <https://gist.github.com/3d516316e3dca78df067485366d31a59>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/compression/ncompress/default.nix:14:3:
```
   |
14 |   meta = {
   |   ^
```
