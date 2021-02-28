From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Sun, 28 Feb 2021 19:12:19 +0000
Message-ID: <114031.rc584345757@nixpkgs.nixlore.dev>
In-Reply-To: <114031.rc584338896@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev> <114031.rc584338896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#discussion_r584345757
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,65 +1,65 @@
> [...]
> -
> +# You can find more instructions on how to build 0ad here:
> +#    https://trac.wildfiregames.com/wiki/BuildInstructions
> +
> +let
> +  # the game requires a special version 78.6.0 of spidermonkey, otherwise
> +  # we get compilation errors. We override the src attribute of spidermonkey_78
> +  # in order to reuse that declartion, while giving it a different source input.

No, i tried to remove that check already and it gives a compilation error.
