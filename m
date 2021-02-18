From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: 1.8.0 -> 1.8.1
Date: Thu, 18 Feb 2021 19:18:39 +0000
Message-ID: <113632.c781576502@nixpkgs.nixlore.dev>
In-Reply-To: <113632@nixpkgs.nixlore.dev>
References: <113632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113632#issuecomment-781576502
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113632` at 33bd0c92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- xdg-desktop-portal <https://gist.github.com/557cd5df53cfcee78ef343cce7d97327>
- xdg-desktop-portal-gtk <https://gist.github.com/5c9b25228286692cd9ca62c56bec842e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/xdg-desktop-portal/default.nix:81:5:
```
   |
81 |     license = licenses.lgpl21;
   |     ^
```
