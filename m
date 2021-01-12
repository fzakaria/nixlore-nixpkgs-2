From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Tue, 12 Jan 2021 11:30:26 +0000
Message-ID: <108947.rc555703151@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc555281799@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc555281799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555703151
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -29,6 +45,14 @@ in
>          type = types.bool;
>        };
>  
> +      translateEnvironment = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to translate the configured environment to native fish.

This is a lot clearer. Thank you!
