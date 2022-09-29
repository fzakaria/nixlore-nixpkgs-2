From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meerk40t: init at 0.8.0031
Date: Thu, 29 Sep 2022 09:45:50 +0000
Message-ID: <190587.rc983319289@nixpkgs.nixlore.dev>
In-Reply-To: <190587.patch.838cdc756057@nixpkgs.nixlore.dev>
References: <190587@nixpkgs.nixlore.dev> <190587.patch.838cdc756057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190587#discussion_r983319289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.2.nix b/pkgs/development/python-modules/wxPython/4.2.nix
> @@ -0,0 +1,131 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export DOXYGEN=${doxygen}/bin/doxygen
> +    export PATH="${wxGTK}/bin:$PATH"
> +    export SDL_CONFIG="${SDL.dev}/bin/sdl-config"

At least doxygen should not be cross friendly here.
