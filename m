From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-settings: 4.16.1 -> 4.16.2
Date: Mon, 14 Jun 2021 18:01:23 +0000
Message-ID: <126851.c860881432@nixpkgs.nixlore.dev>
In-Reply-To: <126851@nixpkgs.nixlore.dev>
References: <126851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126851#issuecomment-860881432
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126851` at a737db01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.xfce4settings (xfce.xfce4-settings)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:366:7:
```
    |
366 |       value = f name (catAttrs name sets);
    |       ^
```
