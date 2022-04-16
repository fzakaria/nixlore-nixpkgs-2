From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Sat, 16 Apr 2022 12:13:25 +0000
Message-ID: <168908.rc851621704@nixpkgs.nixlore.dev>
In-Reply-To: <168908.rc851619677@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev> <168908.rc851619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#discussion_r851621704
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

BTW, the `graalvm17-ce-dev-version` was updated in PR #168816 however the value here wasn't updated because, as I said, it seems the update script didn't update it automatically.

This is why I changed it here but the `graalvm17-ce-sources.json` has no changes.
