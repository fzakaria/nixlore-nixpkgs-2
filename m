From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citations: init at 0.5.1
Date: Thu, 08 Dec 2022 13:00:53 +0000
Message-ID: <202605.rc1043327686@nixpkgs.nixlore.dev>
In-Reply-To: <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
References: <202605@nixpkgs.nixlore.dev> <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202605#discussion_r1043327686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    gettext
> +    glib
> +    ninja
> +    pkg-config
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc
> +    wrapGAppsHook

`wrapGAppsHook4` should be used for GTK 4 apps.
