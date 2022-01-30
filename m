From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.29 -> 4.38
Date: Sun, 30 Jan 2022 10:42:45 +0000
Message-ID: <157102.rc795161665@nixpkgs.nixlore.dev>
In-Reply-To: <157102.rc795106184@nixpkgs.nixlore.dev>
References: <157102@nixpkgs.nixlore.dev> <157102.rc795106184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157102#discussion_r795161665
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/4.38.nix b/pkgs/servers/softether/4.38.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildPhase = ''
> +      mkdir -p $out/bin
> +      sed -i \
> +          -e "/INSTALL_BINDIR=/s|/usr/bin|/bin|g" \
> +          -e "/_DIR=/s|/usr|${dataDir}|g" \
> +          -e "s|\$(INSTALL|$out/\$(INSTALL|g" \
> +          -e "/echo/s|echo $out/|echo |g" \
> +          Makefile

I can't sure v4.38 is working incorrectly, so keep the old version.
