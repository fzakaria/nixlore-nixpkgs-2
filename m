From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Fri, 20 May 2022 12:05:17 +0000
Message-ID: <158044.rc878074370@nixpkgs.nixlore.dev>
In-Reply-To: <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev> <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#discussion_r878074370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    vala
> +    wrapGAppsHook
> +  ];
> +
> +  propagatedBuildInputs = [

Why are all the dependencies propagated?
