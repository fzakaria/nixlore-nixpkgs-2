From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20201107 -> 20220308
Date: Wed, 09 Mar 2022 13:17:34 +0000
Message-ID: <163439.rc822637651@nixpkgs.nixlore.dev>
In-Reply-To: <163439.rc822629300@nixpkgs.nixlore.dev>
References: <163439@nixpkgs.nixlore.dev> <163439.rc822629300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163439#discussion_r822637651
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -14,28 +14,20 @@ assert withGTK -> withGUI;
> [...]
> -    # This is merged and should be present in the next release.
> -    (fetchpatch {
> -      url = "https://github.com/fontforge/fontforge/commit/69e263b2aff29ad22f97f13935cfa97a1eabf207.patch";
> -      sha256 = "06yyf90605aq6ppfiz83mqkdmnaq5418axp9jgsjyjq78b00xb29";
> -    })
> +    # Based on https://salsa.debian.org/fonts-team/fontforge/-/blob/master/debian/patches/0001-add-extra-cmake-install-rules.patch
> +    # and adjusted to apply to 20220308
> +    ./add_extra_install_rules.diff

nice, thanks
