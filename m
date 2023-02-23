From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: add extraEnv argument
Date: Thu, 23 Feb 2023 12:27:07 +0000
Message-ID: <213378.rc1115611298@nixpkgs.nixlore.dev>
In-Reply-To: <213378.rc1115594437@nixpkgs.nixlore.dev>
References: <213378@nixpkgs.nixlore.dev> <213378.rc1115594437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213378#discussion_r1115611298
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -29,6 +30,23 @@ in {
> [...]
>      };
>  
> +    env = mkOption {
> +      type = types.attrs;
> +      description = mdDoc ''
> +        Environment variables to run Steam with.
> +
> +        Uses `lib.strings.toShellVars` internally; see the documentation for more info.

I'm not sure what you mean by that.
