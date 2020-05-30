From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: init at 0.0.14
Date: Sat, 30 May 2020 19:27:53 +0000
Message-ID: <89142.rc432880678@nixpkgs.nixlore.dev>
In-Reply-To: <89142.rc432879349@nixpkgs.nixlore.dev>
References: <89142@nixpkgs.nixlore.dev> <89142.rc432879349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89142#discussion_r432880678
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    requests
> +  ];
> +
> +  meta = with lib; {
> +    description = "A free and open-source Epic Games Launcher alternative";
> +    homepage = https://github.com/derrod/legendary;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.wchresta ];

Thanks :)
