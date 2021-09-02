From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: add tmpOnTmpfsSize
Date: Thu, 02 Sep 2021 13:47:23 +0000
Message-ID: <136471.rc701100126@nixpkgs.nixlore.dev>
In-Reply-To: <136471.patch.f45e8d560e39@nixpkgs.nixlore.dev>
References: <136471@nixpkgs.nixlore.dev> <136471.patch.f45e8d560e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136471#discussion_r701100126
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -24,6 +27,14 @@ with lib;
>        '';
>      };
>  
> +    boot.tmpOnTmpfsSize = mkOption {
> +      type = types.str;
> +      default = "50%";

should the fact that we follow the upstream definition of % be documented? https://github.com/NixOS/nixpkgs/pull/27189#discussion_r126031521
