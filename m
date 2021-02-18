From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amfora: 1.7.2 -> 1.8.0
Date: Thu, 18 Feb 2021 05:17:34 +0000
Message-ID: <113549.c781061592@nixpkgs.nixlore.dev>
In-Reply-To: <113549@nixpkgs.nixlore.dev>
References: <113549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113549#issuecomment-781061592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113549` at efaedfc2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- amfora <https://gist.github.com/177fdf08c71702f4b662448c42b8bf21>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/amfora/default.nix:24:5:
```
   |
24 |     license = with licenses; [ gpl3 ];
   |     ^
```
