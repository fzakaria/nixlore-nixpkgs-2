From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 14 Sep 2022 13:55:42 +0000
Message-ID: <191171.rc970843153@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r970843153
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -15,7 +15,8 @@ let
>  
>    # See discussion at https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298385426
>    # for why this defaults to false, but I (@copumpkin) want to default it to true soon.
> -  shouldCheckMeta = config.checkMeta or false;
> +  # That comment is 5 years old, I think it's time to default to true. See also #191124 ~piegames
> +  shouldCheckMeta = config.checkMeta or true;

This is a breaking change and at the very least needs a changelog entry.
