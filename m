From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dancing-script: init at 2.0
Date: Mon, 28 Mar 2022 14:46:12 +0000
Message-ID: <166057.rc836515061@nixpkgs.nixlore.dev>
In-Reply-To: <166057.patch.c1a3665786ab@nixpkgs.nixlore.dev>
References: <166057@nixpkgs.nixlore.dev> <166057.patch.c1a3665786ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166057#discussion_r836515061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dancing-script/default.nix b/pkgs/data/fonts/dancing-script/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "impallari";
> +    repo = "DancingScript";
> +    rev = "f7f54bc1b8836601dae8696666bfacd306f77e34";
> +    sha256 = "B9oAZFPH3dG/Nt5FfKfFVJYtfUKGK0AXNkQHRC7IgdU=";
> +  };
> +
> +  installPhase = ''
> +    install -m444 -Dt $out/share/fonts/truetype fonts/ttf/*.ttf

If this is just the font we can also only use fetchFromGitHub and postFetch.
