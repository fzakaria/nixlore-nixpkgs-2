From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.btchip: 0.1.30 -> 0.1.31
Date: Sat, 07 Nov 2020 01:36:26 +0000
Message-ID: <102767.c723370231@nixpkgs.nixlore.dev>
In-Reply-To: <102767@nixpkgs.nixlore.dev>
References: <102767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102767#issuecomment-723370231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102767` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- electrum

  5 packages built:

- hwi (python38Packages.hwi)
- python27Packages.btchip
- python37Packages.btchip
- python37Packages.hwi
- python38Packages.btchip

electrum
```
>                       raise OSError(err.errno, 'error while attempting '
                                      'to bind on address %r: %s'
                                      % (sa, err.strerror.lower())) from None
E                                     PermissionError: [Errno 1] error while attempting to bind on address ('127.0.0.1', 42898): operation not permitted

/nix/store/0wkqz5gy7x2sxx02l402l8dpgbn5zq37-python3-3.8.6/lib/python3.8/asyncio/base_events.py:1463: PermissionError
```
