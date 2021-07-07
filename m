From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.5.1 -> 4.5.4
Date: Wed, 07 Jul 2021 14:44:26 +0000
Message-ID: <129539.c875665427@nixpkgs.nixlore.dev>
In-Reply-To: <129539@nixpkgs.nixlore.dev>
References: <129539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129539#issuecomment-875665427
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129539` at 779c81ec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdns-recursor

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/dns/pdns-recursor/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 129539` at 779c81ec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdns-recursor
