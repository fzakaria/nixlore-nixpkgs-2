From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3fs: 1.88 -> 1.89
Date: Fri, 26 Feb 2021 03:55:08 +0000
Message-ID: <114428.c786393761@nixpkgs.nixlore.dev>
In-Reply-To: <114428@nixpkgs.nixlore.dev>
References: <114428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114428#issuecomment-786393761
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114428` at 1b5aea9a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- s3fs <https://gist.github.com/32c54feaae21697bf551b96a3a92134e>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/s3fs/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/s3fs/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
