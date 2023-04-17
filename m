From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Mon, 17 Apr 2023 20:01:45 +0000
Message-ID: <199379.rc1169214494@nixpkgs.nixlore.dev>
In-Reply-To: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169214494
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    xdg-desktop-portal
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/maltejur/discord-screenaudio";
> +    description = "A custom discord client that supports streaming with audio on Linux.";
> +    license = licenses.gpl3;
> +    mainProgram = "discord-screenaudio";

I don't think this is technically necessary since without it, `nix run` will fallback to the derivation's name, but also it shouldn't break anything either.
