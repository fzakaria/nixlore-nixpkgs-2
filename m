From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Thu, 20 May 2021 14:54:04 +0000
Message-ID: <122642.rc636183290@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc631405221@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc631405221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r636183290
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +      gtk3
> +      gobject-introspection
> +      vala gtk-doc
> +      wrapGAppsHook
> +    ];
> +  });
> +
> +  chimara = (stdenv.mkDerivation {

I'm not aware of any other projects that depend on them and they either have no tagged releases or the tagged releases can't be built or used to build gnome-inform7.
