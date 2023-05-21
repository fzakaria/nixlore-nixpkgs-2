From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Sun, 21 May 2023 17:25:55 +0000
Message-ID: <231502.rc1199801339@nixpkgs.nixlore.dev>
In-Reply-To: <231502.rc1196636900@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev> <231502.rc1196636900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#discussion_r1199801339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -107,8 +107,8 @@ in
>      ldap = {
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.openldap;
> -        defaultText = lib.literalExpression "pkgs.openldap";
> +        default = pkgs.openldap-libxcrypt-legacy;

I added a dead basic nixos test, I don't have time for more right now
