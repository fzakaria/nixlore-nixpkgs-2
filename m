From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 04 Jan 2021 06:51:53 +0000
Message-ID: <108366.rc551142269@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.c67333494625@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.c67333494625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r551142269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/click/default.nix b/pkgs/desktops/lomiri/click/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pname = "click-unstable";
> +    inherit version src;
> +
> +    nativeBuildInputs = [ perl wrapGAppsHook ];
> +
> +    propagatedBuildInputs = [ click-c ] ++ (with python3.pkgs; [ chardet pygobject3 ]);
> +
> +    configurePhase = ''

Please do not overwrite configurePhase.
