From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbsplay: 2016-12-17 -> 0.0.94
Date: Sun, 13 Jun 2021 20:43:37 +0000
Message-ID: <126752.c860267703@nixpkgs.nixlore.dev>
In-Reply-To: <126752@nixpkgs.nixlore.dev>
References: <126752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126752#issuecomment-860267703
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126752` at 96e9be09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gbsplay

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl1` is a deprecated license, please check if project uses `gpl1Plus` or `gpl1Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/gbsplay/default.nix:28:5:
```
   |
28 |     license = licenses.gpl1;
   |     ^
```
