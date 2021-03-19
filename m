From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 3.1.0 -> 4.0.1
Date: Fri, 19 Mar 2021 14:49:18 +0000
Message-ID: <116848.c802888507@nixpkgs.nixlore.dev>
In-Reply-To: <116848@nixpkgs.nixlore.dev>
References: <116848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116848#issuecomment-802888507
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116848` at 57144e41 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- findomain <https://gist.github.com/c4ea2a0a83faac7f60ccd61fc3138487>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/findomain/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
