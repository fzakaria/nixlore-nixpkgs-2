From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cquery: remove
Date: Mon, 15 Jun 2020 10:17:33 +0000
Message-ID: <90455.rc440074721@nixpkgs.nixlore.dev>
In-Reply-To: <90455.patch.7c68f54d9526@nixpkgs.nixlore.dev>
References: <90455@nixpkgs.nixlore.dev> <90455.patch.7c68f54d9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90455#discussion_r440074721
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -88,6 +88,7 @@ mapAliases ({
>    cpp-gsl = microsoft_gsl; # added 2019-05-24
>    cupsBjnp = cups-bjnp; # added 2016-01-02
>    cups_filters = cups-filters; # added 2016-08
> +  cquery = throw "cquery has been removed because it is abandoned by upstream. Consider switching to clangd or ccls instead."; # added 2020-07-15

The timestamp is off, should probably be `2020-06-15`. :-)
