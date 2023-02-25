From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 21:27:21 +0000
Message-ID: <161084.rc1117981591@nixpkgs.nixlore.dev>
In-Reply-To: <161084.rc1117968364@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.rc1117968364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117981591
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -107,17 +110,20 @@ rec {
> [...]
> +     To include extra information in the description, pass `extraDescription`.
> +     You can also pass an `example` value, either a literal string or an attribute path.
> 
>       You can omit the default path if the name of the option is also attribute path in nixpkgs.
> -
> -     Type: mkPackageOption :: pkgs -> string -> { default :: [string]; example :: null | string | [string]; } -> option
> +     If the package's name is the end of its attribute path, you can pass an attribute path as the name to use it as the default path.
> +     Otherwise, a list passed as the name is the same as the last string in it.

Yes, that’s correct! That was the intended meaning. I’ll update.
