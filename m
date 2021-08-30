From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fritzing: 0.9.6 -> unstable-2021-09-22
Date: Mon, 30 Aug 2021 07:38:05 +0000
Message-ID: <136142.c908109092@nixpkgs.nixlore.dev>
In-Reply-To: <136142@nixpkgs.nixlore.dev>
References: <136142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136142#issuecomment-908109092
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136142` at 11f069a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fritzing

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/fritzing/default.nix:85:5:
```
   |
85 |     license = with licenses; [ gpl3 cc-by-sa-30 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 136142` at 11f069a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fritzing
