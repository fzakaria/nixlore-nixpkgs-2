From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.24 -> 0.02.25
Date: Mon, 22 Feb 2021 11:41:03 +0000
Message-ID: <113993.c783314358@nixpkgs.nixlore.dev>
In-Reply-To: <113993@nixpkgs.nixlore.dev>
References: <113993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113993#issuecomment-783314358
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113993` at 84a68718 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- powerstat <https://gist.github.com/936a5e5a9608ce15f204bebbfc9a2064>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/powerstat/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
