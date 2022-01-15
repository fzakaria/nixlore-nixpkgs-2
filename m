From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: cleanup love related packages
Date: Sat, 15 Jan 2022 17:14:13 +0000
Message-ID: <155106.rc785333878@nixpkgs.nixlore.dev>
In-Reply-To: <155106.patch.cf1d0dd79d74@nixpkgs.nixlore.dev>
References: <155106@nixpkgs.nixlore.dev> <155106.patch.cf1d0dd79d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155106#discussion_r785333878
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -379,6 +379,7 @@ mapAliases ({
>    gupnp_igd = gupnp-igd; # added 2018-02-25
>    gupnptools = gupnp-tools;  # added 2015-12-19
>    gutenberg = zola;  # added 2018-11-17
> +  hawkthorne = throw "hawkthorne has been removed because it dependend on a broken version of love"; # added 2022-01-15

`depended`
