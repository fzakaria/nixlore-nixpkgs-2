From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: 1.1.8 -> 1.1.9
Date: Thu, 25 Feb 2021 21:31:52 +0000
Message-ID: <114404.c786241594@nixpkgs.nixlore.dev>
In-Reply-To: <114404@nixpkgs.nixlore.dev>
References: <114404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114404#issuecomment-786241594
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114404` at d114bd5f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- buildah
- podman
- slirp4netns <https://gist.github.com/42c0a87560105729f82864d19b57fb33>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/slirp4netns/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 114404` at d114bd5f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- buildah
- podman
- slirp4netns <https://gist.github.com/5e7596c2282c144ca42c4fbedf37aa3a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/slirp4netns/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
