From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-panel-profiles: init at 1.0.13
Date: Wed, 30 Jun 2021 00:07:58 +0000
Message-ID: <128457.rc661041990@nixpkgs.nixlore.dev>
In-Reply-To: <128457.patch.034fdf336f3c@nixpkgs.nixlore.dev>
References: <128457@nixpkgs.nixlore.dev> <128457.patch.034fdf336f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128457#discussion_r661041990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix b/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  sha256 = "sha256-B3Q5d3KBN5m8wY82CIbIugJC8nNS+OcgKchn+TGrDhc=";
> +
> +  nativeBuildInputs = [ intltool gettext ];
> +  propagatedBuildInputs = [ pythonEnv ];
> +
> +  configurePhase = ''
> +    ./configure --prefix=$out
> +  '';

Use configureFlags
