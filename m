From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-krb5: 4.9 -> 4.10
Date: Thu, 01 Apr 2021 17:32:51 +0000
Message-ID: <118265.c812060832@nixpkgs.nixlore.dev>
In-Reply-To: <118265@nixpkgs.nixlore.dev>
References: <118265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118265#issuecomment-812060832
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118265` at 54c59ffe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pam_krb5

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/pam_krb5/default.nix:13:3:
```
   |
13 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 118265` at 54c59ffe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pam_krb5
