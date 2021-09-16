From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-preexec: init at 0.4.1
Date: Thu, 16 Sep 2021 19:47:04 +0000
Message-ID: <138066.rc710426551@nixpkgs.nixlore.dev>
In-Reply-To: <138066.rc709822567@nixpkgs.nixlore.dev>
References: <138066@nixpkgs.nixlore.dev> <138066.rc709822567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138066#discussion_r710426551
X-GitHub-Login: rycee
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

Good point, I missed adding the platform attribute (it must have been missing from the package I copied the code from 😉). Added now.
