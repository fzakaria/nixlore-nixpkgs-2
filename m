From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terra: 1.0.0-beta3 -> 1.0.0-beta5
Date: Mon, 06 Jun 2022 22:18:12 +0000
Message-ID: <175783.rc890612610@nixpkgs.nixlore.dev>
In-Reply-To: <175783.patch.4d96447ebf3b@nixpkgs.nixlore.dev>
References: <175783@nixpkgs.nixlore.dev> <175783.patch.4d96447ebf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175783#discussion_r890612610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -30,12 +30,12 @@ let
> [...]
> +  version = "1.0.0-beta5_${builtins.substring 0 7 src.rev}";
>  
>    src = fetchFromGitHub {
>      owner = "terralang";
>      repo = "terra";
> -    rev = "99ff93f8c60c89bbe2dc7c63eab9bfe2f4c4833e";
> +    rev = "bcc5a81649cb91aaaff33790b39c87feb5f7a4c2";
>      sha256 = "0ww54xjvv6p8jwsh6hml3v527zgnv2gj58gpb818bbg4k1jwa5fl";

You need to update that hash, too.
