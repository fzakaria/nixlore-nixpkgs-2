From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp: 4.4.0 -> 4.5.0, slirp4netns: 1.1.9 -> 1.1.10
Date: Thu, 20 May 2021 09:32:38 +0000
Message-ID: <123783.c844913490@nixpkgs.nixlore.dev>
In-Reply-To: <123783@nixpkgs.nixlore.dev>
References: <123783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123783#issuecomment-844913490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123783` at 63f0b091 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- buildah
- libslirp
- melonDS
- podman
- slirp4netns

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/slirp4netns/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 123783` at 63f0b091 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- buildah
- libslirp
- melonDS
- podman
- slirp4netns
