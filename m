From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsctools: temporarily remove the gscriptor binary
Date: Sat, 20 Feb 2021 13:13:22 +0000
Message-ID: <113775.c782648726@nixpkgs.nixlore.dev>
In-Reply-To: <113775@nixpkgs.nixlore.dev>
References: <113775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113775#issuecomment-782648726
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113775` at bf022ea9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pcsctools <https://gist.github.com/93a14d94ae8b5590629c74ea900dbd5f>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/pcsctools/default.nix:38:5:
```
   |
38 |     maintainers = with maintainers; [ ];
   |     ^
```
