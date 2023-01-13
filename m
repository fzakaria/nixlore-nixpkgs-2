From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 18:55:07 +0000
Message-ID: <208414.rc1069874496@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1069867764@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1069867764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069874496
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -40,12 +38,38 @@ in
> [...]
>        };
>  
> +      binfmt = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Register Java program execution with binfmt";
> +      };
> +

Probably but also a lot of modules do enable options like this.
