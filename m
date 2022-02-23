From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gtkme: init at version 1.5.1
Date: Wed, 23 Feb 2022 21:34:02 +0000
Message-ID: <161423.rc813337501@nixpkgs.nixlore.dev>
In-Reply-To: <161423.patch.ff845153ac41@nixpkgs.nixlore.dev>
References: <161423@nixpkgs.nixlore.dev> <161423.patch.ff845153ac41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161423#discussion_r813337501
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/gtkme/default.nix b/pkgs/development/python2-modules/gtkme/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-NIUgnbfcHjbPfsH3CF2Bywo8owrdsi1wqDoMxOa+2U4=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config pkgs.gobject-introspection ];
> +  buildInputs = [ pkgs.python27Packages.pygobject3 pkgs.gtk3 ];
> +
> +  meta = with lib; {
> +    description = "Manages an Application with Gtk windows, forms, lists and other complex items easily.";

```suggestion
    description = "Manages an Application with Gtk windows, forms, lists and other complex items easily";
```
