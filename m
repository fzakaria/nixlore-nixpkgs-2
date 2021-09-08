From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: add tmpOnTmpfsSize
Date: Wed, 08 Sep 2021 16:24:02 +0000
Message-ID: <136471.rc704580482@nixpkgs.nixlore.dev>
In-Reply-To: <136471.patch.f45e8d560e39@nixpkgs.nixlore.dev>
References: <136471@nixpkgs.nixlore.dev> <136471.patch.f45e8d560e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136471#discussion_r704580482
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -2,6 +2,9 @@
>  
>  with lib;
>  
> +let

not sure if a local variable is justified for just one use?
