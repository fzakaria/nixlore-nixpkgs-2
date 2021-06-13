From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdns-recursor: 2.5.1 -> 2.5.2
Date: Sun, 13 Jun 2021 08:43:12 +0000
Message-ID: <126730.c860175739@nixpkgs.nixlore.dev>
In-Reply-To: <126730@nixpkgs.nixlore.dev>
References: <126730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126730#issuecomment-860175739
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126730` at 79f7b965 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdns-recursor

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/dns/pdns-recursor/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 126730` at 07a8f0c9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdns-recursor
