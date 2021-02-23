From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash: 1.4.0 -> 1.4.1
Date: Tue, 23 Feb 2021 02:00:29 +0000
Message-ID: <114055.c783809417@nixpkgs.nixlore.dev>
In-Reply-To: <114055@nixpkgs.nixlore.dev>
References: <114055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114055#issuecomment-783809417
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114055` at eeb1ec47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clash <https://gist.github.com/2512094845316db8d189e39ccdc78bdc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/clash/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
