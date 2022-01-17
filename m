From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-serve: add openFirewall option
Date: Mon, 17 Jan 2022 23:14:44 +0000
Message-ID: <155295.rc786327485@nixpkgs.nixlore.dev>
In-Reply-To: <155295.rc785821557@nixpkgs.nixlore.dev>
References: <155295@nixpkgs.nixlore.dev> <155295.rc785821557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155295#discussion_r786327485
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -26,6 +26,12 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

Oh, I didn't know that. Fixed, thanks :)
