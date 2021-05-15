From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 03:48:11 +0000
Message-ID: <121546.rc632890085@nixpkgs.nixlore.dev>
In-Reply-To: <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r632890085
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,87 @@
> [...]
>    hardeningDisable = [ "format" ];
>  
> -  # configurePhase = ''
> -  #   sed -i 's@cp /usr/share/automake-.*@@' autogen.sh
> -  #   sh autogen.sh $configureFlags --prefix=$out
> -  # '';
> -  buildInputs = [libedit icu automake autoconf libtool];
> +  buildInputs = [ libedit icu automake autoconf libtool ];

```suggestion
  buildInputs = [ libedit icu ];
```
