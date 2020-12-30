From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyftdi: 0.51.2 -> 0.52.0
Date: Wed, 30 Dec 2020 22:20:18 +0000
Message-ID: <107982.rc550343128@nixpkgs.nixlore.dev>
In-Reply-To: <107982.patch.4c2edb86f266@nixpkgs.nixlore.dev>
References: <107982@nixpkgs.nixlore.dev> <107982.patch.4c2edb86f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107982#discussion_r550343128
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyftdi/default.nix b/pkgs/development/python-modules/pyftdi/default.nix
> @@ -1,24 +1,39 @@
> [...]
> +    longDescription = ''
> +      PyFtdi aims at providing a user-space driver for popular FTDI devices.
> +      This includes UART, GPIO and multi-serial protocols (SPI, I2C, JTAG)
> +      bridges.
> +    '';
>      homepage = "https://github.com/eblot/pyftdi";
>      license = lib.licenses.bsd3;
> +    maintainers = with maintainers; [ fab ];

```suggestion
    maintainers = with lib.maintainers; [ fab ];
```

```
at: (37:24) in file: /home/jon/.cache/nixpkgs-review/pr-107982/nixpkgs/pkgs/development/python-modules/pyftdi/default.nix

    36|     license = lib.licenses.bsd3;
    37|     maintainers = with maintainers; [ fab ];
      |                        ^
    38|   };

undefined variable 'maintainers'
```
