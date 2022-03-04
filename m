From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Fri, 04 Mar 2022 13:02:40 +0000
Message-ID: <153940.rc819551475@nixpkgs.nixlore.dev>
In-Reply-To: <153940.rc780624448@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev> <153940.rc780624448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#discussion_r819551475
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -0,0 +1,69 @@
> [...]
> +        defaultText = literalExpression "pkgs.phosh";
> +        example = literalExpression "pkgs.phosh";
> +        description = ''
> +          Package that should be used for Phosh.
> +        '';
> +      };
> +
> +      user = mkOption {

This is mandatory by default: https://nixos.wiki/wiki/Module#Declarations.
