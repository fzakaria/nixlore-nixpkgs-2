From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: init at 2020-07-01
Date: Thu, 09 Jul 2020 20:09:29 +0000
Message-ID: <92336.rc452461826@nixpkgs.nixlore.dev>
In-Reply-To: <92336.rc452058169@nixpkgs.nixlore.dev>
References: <92336@nixpkgs.nixlore.dev> <92336.rc452058169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92336#discussion_r452461826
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

As far as I know adding _unstable_ to the name is not mandatory. There are some discussions on how it should be done (but I am failing to find the link now). It would be part of _pname_ or _version_? It should appear before or after the date? I do not like it written just before the date because it could be understood as part of _pname_, while it really is not (or is it?). I prefer not using _unstable_ on packages without an explicit need to distinguish from stable versions simultaneously available in nixpkgs.
