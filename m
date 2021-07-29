From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 08:38:27 +0000
Message-ID: <131864.rc678945997@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923616@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r678945997
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    EOF
> +
> +    chmod +x $out/bin/launch-rott
> +
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ desktopItem ];

This is also a strategy I've seen in some other expressions, but I also have a different preference. I typically give the preference to reduce the amount of nested expressions and rather use in-between values and keep the expression "more flat"

Again, if this is a convention we agree with in the community I'll happily change it.
