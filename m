From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 0.5.2 -> 1.0.0
Date: Fri, 06 Nov 2020 01:28:51 +0000
Message-ID: <102973.rc518470301@nixpkgs.nixlore.dev>
In-Reply-To: <102973.rc518469610@nixpkgs.nixlore.dev>
References: <102973@nixpkgs.nixlore.dev> <102973.rc518469610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102973#discussion_r518470301
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -24,6 +36,10 @@ in nodePackages."matrix-appservice-discord-git+https://github.com/Half-Shot/matr
> [...]
>    '';
>  
> -  # other metadata generated and inherited from ./node-package.nix
> -  meta.maintainers = with stdenv.lib.maintainers; [ pacien ];
> +  meta = {
> +    description = "A bridge between Matrix and Discord.";
> +    homepage = "https://github.com/Half-Shot/matrix-appservice-discord";
> +    license = lib.licenses.asl20;

Added and amended.
