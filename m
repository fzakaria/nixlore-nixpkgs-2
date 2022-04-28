From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pam: added `origin` option to pamu2f
Date: Thu, 28 Apr 2022 08:40:47 +0000
Message-ID: <167514.rc860634592@nixpkgs.nixlore.dev>
In-Reply-To: <167514.patch.327d99c0cace@nixpkgs.nixlore.dev>
References: <167514@nixpkgs.nixlore.dev> <167514.patch.327d99c0cace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167514#discussion_r860634592
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -878,6 +878,24 @@ in
> [...]
> 
> +      origin = mkOption {
> +        default = null;
> +        type = with types; nullOr str;
> +        description = ''
> +            By default <literal>pam-u2f</literal> module sets the origin
> +            to <literal>pam://$HOSTNAME</literal>.
> +            Setting origin to an host independet value will allow you to

typo s/independet/independent
