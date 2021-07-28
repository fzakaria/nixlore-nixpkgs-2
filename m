From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mlvwm: init at 0.9.3
Date: Wed, 28 Jul 2021 12:32:07 +0000
Message-ID: <131576.rc678255699@nixpkgs.nixlore.dev>
In-Reply-To: <131576.patch.39f65ee33dd0@nixpkgs.nixlore.dev>
References: <131576@nixpkgs.nixlore.dev> <131576.patch.39f65ee33dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131576#discussion_r678255699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/mlvwm/default.nix b/pkgs/applications/window-managers/mlvwm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    xmkmf
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,etc,man/man1}
> +    cp mlvwm/mlvwm $out/bin
> +    cp man/mlvwm.man $out/man/man1/mlvwm.1

Please use installManPage.
