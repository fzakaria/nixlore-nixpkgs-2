From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Fri, 09 Jun 2023 07:54:27 +0000
Message-ID: <226373.rc1223971725@nixpkgs.nixlore.dev>
In-Reply-To: <226373.rc1223284559@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev> <226373.rc1223284559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#discussion_r1223971725
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-FG3X1dOF9KRHHSnd5/zP+GrYCB2O0y+tnI5/l9tNhyE=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libGL libXext libXrandr ]
> +                ++ lib.optionals stdenv.isDarwin [ Cocoa ]
> +                ++ lib.optionals stdenv.isLinux [ libX11 ];

Not sure what you mean by "those should be x11, too", but I've applied everything else.
