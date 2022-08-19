From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Fri, 19 Aug 2022 02:00:32 +0000
Message-ID: <187303.rc949733958@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc949605609@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc949605609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r949733958
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libXext
> +    libXinerama
> +    libXrandr
> +  ];
> +
> +  pythonImportsCheck = [ "DisplayCAL" ];
> +
> +  doCheck = false; # Tests try to access an X11 session.

I added more information to the comment on why this isn't possible.
