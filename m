From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm17-ce, graalvm11-ce: 22.0.0.2 -> 22.1.0
Date: Wed, 27 Apr 2022 22:13:53 +0000
Message-ID: <170687.rc860284048@nixpkgs.nixlore.dev>
In-Reply-To: <170687.patch.8fa669acb458@nixpkgs.nixlore.dev>
References: <170687@nixpkgs.nixlore.dev> <170687.patch.8fa669acb458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170687#discussion_r860284048
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -12,9 +12,11 @@ let
> [...]
> +    Don't change these values! They will be updated by the update script, see ./update.nix.
>    */
> -  graalvm11-ce-release-version = "22.0.0.2";
> -  graalvm17-ce-release-version = "22.0.0.2";
> +  graalvm11-ce-release-version = "22.1.0";
> +  graalvm17-ce-release-version = "22.1.0";
>    graalvm11-ce-dev-version = "22.2.0-dev-20220415_1945";
>    graalvm17-ce-dev-version = "22.2.0-dev-20220415_1945";

You can delete the `graalvmXX-ce-dev-version` likes I think.
