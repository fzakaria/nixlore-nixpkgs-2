From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: 0.99.6 -> 0.99.8.1
Date: Wed, 24 Feb 2021 20:49:53 +0000
Message-ID: <114271.c785375060@nixpkgs.nixlore.dev>
In-Reply-To: <114271@nixpkgs.nixlore.dev>
References: <114271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114271#issuecomment-785375060
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114271` at 3d1486ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- siril <https://gist.github.com/bc55c224ffffec63877c51bb65db03af>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/astronomy/siril/default.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
