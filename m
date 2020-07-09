From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: init at 2020-07-01
Date: Thu, 09 Jul 2020 21:07:24 +0000
Message-ID: <92336.rc452490712@nixpkgs.nixlore.dev>
In-Reply-To: <92336.rc452058169@nixpkgs.nixlore.dev>
References: <92336@nixpkgs.nixlore.dev> <92336.rc452058169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92336#discussion_r452490712
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/marwaita/default.nix b/pkgs/data/themes/marwaita/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, gtk-engine-murrine
> +, gtk_engines
> +, librsvg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "marwaita";
> +  version = "2020-07-01";

There are plenty of discussions regarding this use of _unstable_. In particular [this comment](https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-629870275) express my thinking about it.

Some links:
https://github.com/NixOS/nixpkgs/pull/88023
https://github.com/NixOS/nixpkgs/issues/68518
https://github.com/NixOS/nixpkgs/pull/86430
