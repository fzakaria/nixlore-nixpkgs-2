From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gettext-camomile: init at 0.4.2
Date: Fri, 02 Apr 2021 14:52:02 +0000
Message-ID: <118281.rc606271944@nixpkgs.nixlore.dev>
In-Reply-To: <118281.rc605981357@nixpkgs.nixlore.dev>
References: <118281@nixpkgs.nixlore.dev> <118281.rc605981357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118281#discussion_r606271944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
> @@ -0,0 +1,16 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [ ounit ];
> +
> +  meta = ocaml_gettext.meta // {
> +    description = "Internationalization library using camomile (i18n)";
> +  };
> +
> +}

> Can you please explain why it is better not to put a blank line here so that I don’t repeat the same mistake in the future?

Because no blank line is needed there.

> A link to formatting guidelines would be appreciated.

There are none and people would bikesheed until death about it.

> proposed nixpkgs-fmt would reformat this.

because it is not designed to do this.
