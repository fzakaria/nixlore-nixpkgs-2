From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-preexec: init at 0.4.1
Date: Thu, 16 Sep 2021 06:41:48 +0000
Message-ID: <138066.rc709822567@nixpkgs.nixlore.dev>
In-Reply-To: <138066.patch.705e591f1c3d@nixpkgs.nixlore.dev>
References: <138066@nixpkgs.nixlore.dev> <138066.patch.705e591f1c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138066#discussion_r709822567
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bash/bash-preexec/default.nix b/pkgs/development/libraries/bash/bash-preexec/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dm755 $src/bash-preexec.sh $out/share/bash/bash-preexec.sh
> +  '';
> +
> +  meta = with lib; {
> +    description = "preexec and precmd functions for Bash just like Zsh";
> +    license = licenses.mit;
> +    homepage = "https://github.com/rcaloras/bash-preexec";
> +    maintainers = [ maintainers.rycee ];

would you mind adding the platforms meta attribute ?
reading the github repo, it seems that `platforms.unix` would be good here.
I wonder why darwin is not being marked for building this package.
