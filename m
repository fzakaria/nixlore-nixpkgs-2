From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add an option for ExecCondition
Date: Thu, 11 Nov 2021 18:23:55 +0000
Message-ID: <142606.rc747724271@nixpkgs.nixlore.dev>
In-Reply-To: <142606.patch.2438bd9f6b9f@nixpkgs.nixlore.dev>
References: <142606@nixpkgs.nixlore.dev> <142606.patch.2438bd9f6b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142606#discussion_r747724271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -321,6 +321,15 @@ in rec {
>        '';
>      };
>  
> +    condition = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = ''
> +        Shell commands executed to determine whether the service

This can be written without the line break.
