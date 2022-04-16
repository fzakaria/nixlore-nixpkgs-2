From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Sat, 16 Apr 2022 11:48:46 +0000
Message-ID: <168908.rc851619677@nixpkgs.nixlore.dev>
In-Reply-To: <168908.patch.6b2691d7ce0e@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev> <168908.patch.6b2691d7ce0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#discussion_r851619677
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -15,8 +15,8 @@ let
>    */
>    graalvm11-ce-release-version = "22.0.0.2";
>    graalvm17-ce-release-version = "22.0.0.2";
> -  graalvm11-ce-dev-version = "22.2.0-dev-20220401_1942";
> -  graalvm17-ce-dev-version = "22.2.0-dev-20220401_1942";
> +  graalvm11-ce-dev-version = "22.2.0-dev-20220415_1945";
> +  graalvm17-ce-dev-version = "22.2.0-dev-20220415_1945";

This field seems to not being updated automatically, so I had to set a new version by hand.

CC @tricktron.
