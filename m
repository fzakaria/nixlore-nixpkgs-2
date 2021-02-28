From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: 0.9.63 -> 0.9.64
Date: Sun, 28 Feb 2021 12:47:10 +0000
Message-ID: <114651.c787446967@nixpkgs.nixlore.dev>
In-Reply-To: <114651@nixpkgs.nixlore.dev>
References: <114651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114651#issuecomment-787446967
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114651` at 1ff47316 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gammy <https://gist.github.com/c7f499cc99fa86646177497c1af0669e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/gammy/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
