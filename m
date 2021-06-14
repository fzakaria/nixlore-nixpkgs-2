From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-screenshooter: 1.9.8 -> 1.9.9
Date: Mon, 14 Jun 2021 05:21:28 +0000
Message-ID: <126786.c860372176@nixpkgs.nixlore.dev>
In-Reply-To: <126786@nixpkgs.nixlore.dev>
References: <126786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126786#issuecomment-860372176
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126786` at ce975a51 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.xfce4-screenshooter

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:366:7:
```
    |
366 |       value = f name (catAttrs name sets);
    |       ^
```
