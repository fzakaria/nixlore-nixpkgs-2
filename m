From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] putty: 0.74 -> 0.75
Date: Sat, 17 Jul 2021 13:47:59 +0000
Message-ID: <130455.c881902165@nixpkgs.nixlore.dev>
In-Reply-To: <130455@nixpkgs.nixlore.dev>
References: <130455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130455#issuecomment-881902165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130455` at 01e9acfe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- putty

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/remote/putty/default.nix:44:3:
```
   |
44 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 130455` at 01e9acfe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- putty
