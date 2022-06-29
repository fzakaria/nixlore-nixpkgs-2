From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 29 Jun 2022 00:44:42 +0000
Message-ID: <153665.rc909105295@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc909088053@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc909088053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r909105295
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -57,112 +64,63 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Parallels Tools for Linux guests";
>      homepage = "https://parallels.com";
> -    platforms = [ "i686-linux" "x86_64-linux" ];
> +    platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];
>      license = licenses.unfree;
> -    # I was making this package blindly and requesting testing from the real user,
> -    # so I can't even test it by myself and won't provide future updates.
> -    maintainers = with maintainers; [ abbradar ];

I can be a maintainer of this package, at least I'm quite motivated to keep it updated :)
