From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpulimit: 2.6 -> 2.7
Date: Wed, 12 May 2021 08:40:53 +0000
Message-ID: <122690.c839585658@nixpkgs.nixlore.dev>
In-Reply-To: <122690@nixpkgs.nixlore.dev>
References: <122690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122690#issuecomment-839585658
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122690` at 46b6c025 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cpulimit

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/cpulimit/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 122690` at 46b6c025 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cpulimit

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/cpulimit/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
