From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.window-is-ready-remover: remove custom packaging and create alias
Date: Fri, 14 May 2021 00:48:16 +0000
Message-ID: <122921.c840920418@nixpkgs.nixlore.dev>
In-Reply-To: <122921@nixpkgs.nixlore.dev>
References: <122921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122921#issuecomment-840920418
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122921` at 47774d4b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.window-is-ready-remover

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/gnome/extensions/window-is-ready-remover/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
