From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: 2612 -> 2612.1
Date: Sun, 13 Dec 2026 10:51:26 +0000
Message-ID: <601748.rc4903631853@nixpkgs.nixlore.dev>
In-Reply-To: <601748.rc4903487026@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev> <601748.rc4903487026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748#discussion_r4903631853
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -99,13 +99,15 @@ let
>  in
>  llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    pname = "fex";
> -  version = "2612";
> +  version = "2612.1";
>  
> +  # The update bot builds on x86_64-linux, where this package is unavailable
> +  # nixpkgs-update: no auto update

Alright fair enough.

> This package is in the gaming team list

? First time hearing of a gaming team. And I don't think it is, they are not in the maintainers... in fact they are only on the maintainers of 4 packages. Unless you mean some list that is not the maintainers list .... ?

https://github.com/user-attachments/assets/88622775-2773-4907-b343-d9f538c0899e
