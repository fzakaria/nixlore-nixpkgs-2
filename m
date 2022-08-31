From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.lamdera: init at 1.0.1
Date: Wed, 31 Aug 2022 07:54:24 +0000
Message-ID: <188783.rc959271580@nixpkgs.nixlore.dev>
In-Reply-To: <188783.rc958909652@nixpkgs.nixlore.dev>
References: <188783@nixpkgs.nixlore.dev> <188783.rc958909652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188783#discussion_r959271580
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/lamdera.nix b/pkgs/development/compilers/elm/packages/lamdera.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +
> +  installPhase = ''
> +    install -m755 -D $src $out/bin/lamdera
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://lamdera.com;

Sorry, I wrote the initial version of this derivation long before I was aware that URL literals are discouraged. It would be good to get a CI linter for this.
