From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Sun, 07 Jun 2020 12:42:15 +0000
Message-ID: <89662.rc436359421@nixpkgs.nixlore.dev>
In-Reply-To: <89662.patch.ad2330f642bb@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.patch.ad2330f642bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436359421
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -45,6 +47,21 @@ in
>          '';
>        };
>  
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool str ]);
> +        default = {};
> +        description = ''
> +          ssmtp configuration. Refer to

totally optional, but to reference a man-page in docbook, you can also do something like this: `<citerefentry><refentrytitle>ssmtp</refentrytitle><manvolnum>5</manvolnum></citerefentry>`.
