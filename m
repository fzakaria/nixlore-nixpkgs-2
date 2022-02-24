From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gtkme: init at version 1.5.1
Date: Thu, 24 Feb 2022 05:33:10 +0000
Message-ID: <161423.rc813559314@nixpkgs.nixlore.dev>
In-Reply-To: <161423.rc813336387@nixpkgs.nixlore.dev>
References: <161423@nixpkgs.nixlore.dev> <161423.rc813336387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161423#discussion_r813559314
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/gtkme/default.nix b/pkgs/development/python2-modules/gtkme/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-NIUgnbfcHjbPfsH3CF2Bywo8owrdsi1wqDoMxOa+2U4=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config pkgs.gobject-introspection ];
> +  buildInputs = [ pkgs.python27Packages.pygobject3 pkgs.gtk3 ];

you mean I should add them as input to the derivation.
