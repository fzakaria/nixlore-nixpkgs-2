From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 7.10 -> 7.11
Date: Sun, 21 Feb 2021 19:45:37 +0000
Message-ID: <113941.c782914215@nixpkgs.nixlore.dev>
In-Reply-To: <113941@nixpkgs.nixlore.dev>
References: <113941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113941#issuecomment-782914215
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113941` at 3669ac9a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- ferm <https://gist.github.com/369af34822aa9248e8cbaf0829662379>
- firehol <https://gist.github.com/7f124c86ef1fd95f764e98a2620d7195>
- ipset <https://gist.github.com/bbfefcadb0d9eaba09598d46b1bd684e>
- k3s <https://gist.github.com/dbd5cccbd9c9fc3c40839b00f253b90d>
- shorewall <https://gist.github.com/c2f6c07a17525d592da023a594e649ad>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/ipset/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/ipset/default.nix:20:5:
```
   |
20 |     license = licenses.gpl2;
   |     ^
```
