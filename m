From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.tumbler: 0.2.9 -> 4.16.0
Date: Tue, 09 Mar 2021 22:41:23 +0000
Message-ID: <115630.c794555995@nixpkgs.nixlore.dev>
In-Reply-To: <115630@nixpkgs.nixlore.dev>
References: <115630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115630#issuecomment-794555995
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115630` at 9a424d09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xfce.tumbler <https://gist.github.com/f96f95d2935ce1c11176946d9eb1fb7e>

  1 suggestion:

- warning: unused-argument

Unused argument: `libjpeg`.
Near pkgs/desktops/xfce/core/tumbler/default.nix:8:3:
```
  |
8 | , libjpeg
  |   ^
```
