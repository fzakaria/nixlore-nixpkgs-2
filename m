From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.lamdera: init at 1.0.1
Date: Tue, 30 Aug 2022 20:44:59 +0000
Message-ID: <188783.rc958913648@nixpkgs.nixlore.dev>
In-Reply-To: <188783.rc958909652@nixpkgs.nixlore.dev>
References: <188783@nixpkgs.nixlore.dev> <188783.rc958909652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188783#discussion_r958913648
X-GitHub-Login: turboMaCk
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

should we be using strings @ajs124 ?
