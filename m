From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: 2020-08-20 -> 2021-01-21
Date: Thu, 08 Apr 2021 09:38:44 +0000
Message-ID: <118792.rc609510578@nixpkgs.nixlore.dev>
In-Reply-To: <118792.patch.29f26a9b8048@nixpkgs.nixlore.dev>
References: <118792@nixpkgs.nixlore.dev> <118792.patch.29f26a9b8048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118792#discussion_r609510578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -2,23 +2,15 @@
> [...]
> -    sha256 = "1cby66jg511zxs1i535mflafhryla9764mnrzacxppimxpancv3s";
> +    rev = "48e7c19c92a77554403e1347447f8e2cfd780228";
> +    sha256 = "0nw2kgblpq6qlr43gbfxqvq0c83664f4czfwzsyfjr47rj00iyq7";
>    };
>  
> -  patches = [
> -    # https://github.com/cilynx/rtl88x2bu/pull/58
> -    (fetchpatch {

Please remove fetchpatch from inputs.
