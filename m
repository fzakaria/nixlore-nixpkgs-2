From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 12:47:02 +0000
Message-ID: <182405.rc928119858@nixpkgs.nixlore.dev>
In-Reply-To: <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928119858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    python3
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [ dbus glib gtk4 libadwaita sqlite ];

Might be nice to have this one dependency per line as well so that `git blame` in the future works well.
