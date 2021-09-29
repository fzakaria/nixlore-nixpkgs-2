From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: Add secrets handling
Date: Wed, 29 Sep 2021 15:02:54 +0000
Message-ID: <139466.rc718612860@nixpkgs.nixlore.dev>
In-Reply-To: <139466.rc718429624@nixpkgs.nixlore.dev>
References: <139466@nixpkgs.nixlore.dev> <139466.rc718429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139466#discussion_r718612860
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -38,6 +42,15 @@ in {
>            For this to work, the <literal>ssh</literal> SSS service must be enabled in the sssd configuration.
>          '';
>        };
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          File containing environment variables to be passed to the sssd service,

Thanks for your input! That looks indeed quite useful. I'm going to update the description later (possibly tonight).

And it is good to know that #24288 exists. I wasn't aware of that :)
