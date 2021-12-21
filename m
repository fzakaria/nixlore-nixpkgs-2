From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Tue, 21 Dec 2021 17:04:42 +0000
Message-ID: <151575.rc773305434@nixpkgs.nixlore.dev>
In-Reply-To: <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev> <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#discussion_r773305434
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tworld2/default.nix b/pkgs/games/tworld2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    mkdir $out
> +    cp COPYING README $out
> +    cp -r data res sets $out
> +    mkdir $out/bin
> +    cp tworld2 $out/bin
> +    mkdir -p $out/man/man6
> +    cp docs/tworld2.6 $out/man/man6

Maybe use [`installManPage`](https://nixos.org/manual/nixpkgs/stable/#installshellfiles) instead
