From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyftdi: 0.51.2 -> 0.52.0
Date: Thu, 31 Dec 2020 09:19:27 +0000
Message-ID: <107982.rc550437636@nixpkgs.nixlore.dev>
In-Reply-To: <107982.rc550343128@nixpkgs.nixlore.dev>
References: <107982@nixpkgs.nixlore.dev> <107982.rc550343128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107982#discussion_r550437636
X-GitHub-Login: fabaff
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

Thanks.
