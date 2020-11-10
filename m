From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gp-saml-gui: init at c557c32
Date: Tue, 10 Nov 2020 09:35:08 +0000
Message-ID: <103244.rc520417910@nixpkgs.nixlore.dev>
In-Reply-To: <103244.patch.a0c616acc9c3@nixpkgs.nixlore.dev>
References: <103244@nixpkgs.nixlore.dev> <103244.patch.a0c616acc9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103244#discussion_r520417910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = version;
> +    sha256 = "1yaqd8rf9lhahhdycpdrih70imp771b0ihs66clc7j7c3nxr8lym";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook webkitgtk gobject-introspection ];
> +  buildInputs = [
> +    gtk3 glib-networking
> +  ];

```suggestion
  buildInputs = [ gtk3 glib-networking ];
```
