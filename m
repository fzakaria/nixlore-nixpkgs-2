From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipscan: fix and update broken package
Date: Thu, 31 Aug 2023 11:29:31 +0000
Message-ID: <252363.rc1311491261@nixpkgs.nixlore.dev>
In-Reply-To: <252363.rc1311342284@nixpkgs.nixlore.dev>
References: <252363@nixpkgs.nixlore.dev> <252363.rc1311342284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252363#discussion_r1311491261
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -81,6 +81,7 @@ mapAliases ({
>    amuleGui = throw "amuleGui was renamed to amule-gui"; # Added 2022-02-11
>    amsn = throw "amsn has been removed due to being unmaintained"; # Added 2020-12-09
>    angelfish = libsForQt5.kdeGear.angelfish; # Added 2021-10-06
> +  angryipscanner = ipscan; # Added 2023-08-30

Thanks for the info, @SuperSandro2000!
How would I then best go about adding a proper alias for the package, as I imaging most people would search for `angryipscanner` when looking for the `ipscan` package?
