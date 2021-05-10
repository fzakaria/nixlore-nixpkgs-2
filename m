From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblscp: 0.6.0 -> 0.9.2
Date: Mon, 10 May 2021 00:56:31 +0000
Message-ID: <122404.c835997109@nixpkgs.nixlore.dev>
In-Reply-To: <122404@nixpkgs.nixlore.dev>
References: <122404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122404#issuecomment-835997109
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122404` at e61d6106 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- liblscp
- qsampler

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/liblscp/default.nix:21:5:
```
   |
21 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 122404` at e61d6106 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- liblscp
- qsampler

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/liblscp/default.nix:21:5:
```
   |
21 |     license = licenses.gpl2;
   |     ^
```
