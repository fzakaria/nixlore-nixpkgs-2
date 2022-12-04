From: "JensAc" <JensAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sun, 04 Dec 2022 11:59:16 +0000
Message-ID: <162871.rc1038957946@nixpkgs.nixlore.dev>
In-Reply-To: <162871.rc1038751386@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.rc1038751386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038957946
X-GitHub-Login: JensAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +          coreutils
> +          which
> +        ]}
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "http://www.brother.com/";
> +      description = "Brother ${model} printer driver";

:+1:
