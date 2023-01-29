From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 1.0.0 -> 1.2.0
Date: Sun, 29 Jan 2023 17:14:11 +0000
Message-ID: <213379.rc1090015746@nixpkgs.nixlore.dev>
In-Reply-To: <213379.patch.ee303854a073@nixpkgs.nixlore.dev>
References: <213379@nixpkgs.nixlore.dev> <213379.patch.ee303854a073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213379#discussion_r1090015746
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -34,28 +36,34 @@ let
> [...]
> -    # https://github.com/gabime/spdlog/pull/1241 (current solution)
> -    # https://github.com/gabime/spdlog/issues/1897 (previous solution)
> -    cmakeFlags = oldAttrs.cmakeFlags ++ [
> -      "-DSPDLOG_FMT_EXTERNAL=OFF"
> -    ];
> +    # Use as header-only library.
> +    #
> +    # Spdlog 1.11 requires fmt version 8 while mircormamba requires

typo: mircormamba -> micromamba
