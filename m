From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Sat, 07 Jan 2023 21:33:25 +0000
Message-ID: <208902.rc1064049488@nixpkgs.nixlore.dev>
In-Reply-To: <208902.rc1060846612@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.rc1060846612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1064049488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -181,7 +181,13 @@ in
> [...]
>        };
> +    };
>  
> +    system.showSystemDiffOnRebuild = mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      example = true;
> +      description = lib.mdDoc "Wether to diff the system against the currenly activated one on a NixOS system activation.";

Then I would have ``Whether to enable`` as a prefix. I am fine with rewording this, just suggest something, but I didn't like anything that started with string.
