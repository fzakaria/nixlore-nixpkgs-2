From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysvinit: 2.97 -> 2.99
Date: Tue, 09 Mar 2021 22:49:20 +0000
Message-ID: <115632.c794563616@nixpkgs.nixlore.dev>
In-Reply-To: <115632@nixpkgs.nixlore.dev>
References: <115632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115632#issuecomment-794563616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115632` at 620a0dbf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- sysvinit <https://gist.github.com/29c9458f3ab68ee4befbd64dea97cfb6>
- sysvtools <https://gist.github.com/38ab102cecf5689cec2ec9a8aff8abb3>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysvinit/default.nix:39:3:
```
   |
39 |   meta = {
   |   ^
```
