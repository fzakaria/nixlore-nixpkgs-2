From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: 0.10.49 -> 0.10.50
Date: Wed, 16 Jun 2021 09:52:16 +0000
Message-ID: <127034.c862219771@nixpkgs.nixlore.dev>
In-Reply-To: <127034@nixpkgs.nixlore.dev>
References: <127034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127034#issuecomment-862219771
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127034` at 6f325eb8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- abiword
- gnumeric
- goffice
- nip2

--------

Result of `nixpkgs-review pr 127034` at 6f325eb8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- abiword
- diffoscope
- gnumeric
- goffice
- nip2

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/goffice/default.nix:33:3:
```
   |
33 |   meta = {
   |   ^
```
