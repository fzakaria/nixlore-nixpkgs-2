From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi: 1.2.3 -> 1.2.4
Date: Sun, 07 Feb 2021 09:14:57 +0000
Message-ID: <112274.c774640181@nixpkgs.nixlore.dev>
In-Reply-To: <112274@nixpkgs.nixlore.dev>
References: <112274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112274#issuecomment-774640181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112274` at f824cc12 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wofi <https://gist.github.com/21614dace4dac6bb29a7c515f6f33e06>

  1 warning produced:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/wofi/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
