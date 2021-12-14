From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 07:04:37 +0000
Message-ID: <150548.rc768367436@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc768161301@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc768161301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r768367436
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,53 @@
> [...]
> +      sphinx_rtd_theme
> +      breathe
> +      lxml
> +    ]))
> +    doxygen
> +    graphviz
> +
> +    gobject-introspection

Added a separate `enableGI` argument that defaults to this, if someone really wants to shoot themselves in the foot, they can go ahead and override.
