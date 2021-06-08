From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblouis: 3.17.0 -> 3.18.0
Date: Tue, 08 Jun 2021 07:34:53 +0000
Message-ID: <126160.c856532562@nixpkgs.nixlore.dev>
In-Reply-To: <126160@nixpkgs.nixlore.dev>
References: <126160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126160#issuecomment-856532562
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126160` at 8c3cc186 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- orca (gnome.orca)
- liblouis
- pantheon.elementary-session-settings

--------

Result of `nixpkgs-review pr 126160` at 8c3cc186 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- orca (gnome.orca)
- liblouis
- pantheon.elementary-session-settings

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/liblouis/default.nix:64:5:
```
   |
64 |     license = licenses.lgpl21;
   |     ^
```
