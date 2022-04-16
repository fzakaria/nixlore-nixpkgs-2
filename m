From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Sat, 16 Apr 2022 16:02:49 +0000
Message-ID: <168908.rc851645150@nixpkgs.nixlore.dev>
In-Reply-To: <168908.rc851619677@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev> <168908.rc851619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#discussion_r851645150
X-GitHub-Login: tricktron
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

@thiagokokada Let's merge and fix it in another pr. I currently can't reproduce this, so I'd be glad if you open a new issue and tell me the exact steps to get the above-mentioned behaviour. Then I can have look at it in more detail.
