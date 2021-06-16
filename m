From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensio: 2.2.5 -> 2.2.7
Date: Wed, 16 Jun 2021 07:30:41 +0000
Message-ID: <127020.c862124170@nixpkgs.nixlore.dev>
In-Reply-To: <127020@nixpkgs.nixlore.dev>
References: <127020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127020#issuecomment-862124170
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127020` at b819b82e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gensio
- ser2net

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 127020` at b819b82e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gensio
- ser2net

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
