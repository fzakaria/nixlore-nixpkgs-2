From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:26:45 +0000
Message-ID: <108625.rc553033511@nixpkgs.nixlore.dev>
In-Reply-To: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553033511
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -56,23 +56,50 @@ in {
>  
>      brightness = {
>        day = mkOption {
> -        type = types.str;
> -        default = "1";
> +        type = types.float;
> +        default = 1.0;

This is also technically a breaking change. I can document it in release notes if necessary.
