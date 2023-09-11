From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron_9: remove
Date: Mon, 11 Sep 2023 22:50:08 +0000
Message-ID: <254554.rc1322150091@nixpkgs.nixlore.dev>
In-Reply-To: <254554.rc1321986459@nixpkgs.nixlore.dev>
References: <254554@nixpkgs.nixlore.dev> <254554.rc1321986459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254554#discussion_r1322150091
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1410,6 +1412,7 @@ mapAliases ({
>    polarssl = throw "'polarssl' has been renamed to/replaced by 'mbedtls'"; # Converted to throw 2022-02-22
>    polymc = throw "PolyMC has been removed from nixpkgs due to a hostile takeover by a rogue maintainer. The rest of the maintainers have made a fork which is packaged as 'prismlauncher'"; # Added 2022-10-18
>    polysh = throw "polysh has been removed from nixpkgs as the upstream has abandoned the project"; # Added 2022-01-01
> +  pomotroid = throw "pomotroid has been removed from nixpkgs, because it depended on an insecure version of electron"; # Added 2022-11-18

oops. that's a cherry-pick from #201768

I can adjust the date tomorrow
