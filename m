From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 10:38:24 +0000
Message-ID: <230832.rc1189714985@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1188635642@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1188635642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189714985
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -1,22 +1,45 @@
> [...]
> +    libICE libSM libXmu libXi libXt libXext libX11 libXrender libXcursor libXfixes
>      libXrender libXcomposite libXdamage libXtst libxcb libXScrnSaver
> -  ]);
> +    libXrandr
> +    libxcb xcbutil xcbutilimage xcbutilrenderutil xcbutilcursor xcbutilkeysyms xcbutilwm
> +  ]) ++ [
> +    make_empty_ocl_in_etc
> +  ];

Best try it for yourself. If you're going to do that, please do it in a separate commit so it's easy to tell which deps you added.
