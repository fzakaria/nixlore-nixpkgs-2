From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 17:36:31 +0000
Message-ID: <207187.rc1055695038@nixpkgs.nixlore.dev>
In-Reply-To: <207187.rc1055628282@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.rc1055628282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r1055695038
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -29,6 +43,17 @@ with lib;
>        '';
>      };
>  
> +    _module.assertAndWarn = mkOption {

Perhaps a middle ground would be for `_module.assertAndWarn` to be a module-system-standardized _interface_ rather than a full-featured implementation of the concept?
