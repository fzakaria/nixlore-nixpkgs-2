From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Tue, 11 Jul 2023 19:39:47 +0000
Message-ID: <226373.rc1260199690@nixpkgs.nixlore.dev>
In-Reply-To: <226373.rc1231983990@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev> <226373.rc1231983990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#discussion_r1260199690
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    fetchSubmodules = true;
> +    sha256 = "sha256-FG3X1dOF9KRHHSnd5/zP+GrYCB2O0y+tnI5/l9tNhyE=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libGL ]
> +                ++ lib.optionals stdenv.isDarwin [ Cocoa ]
> +                ++ lib.optionals stdenv.isLinux [ libX11 libXext libXrandr ];

Sorry for the late response, busy month!
