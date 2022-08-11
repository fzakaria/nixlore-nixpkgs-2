From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: init at unstable-2022-08-05
Date: Thu, 11 Aug 2022 20:08:34 +0000
Message-ID: <185308.rc943893466@nixpkgs.nixlore.dev>
In-Reply-To: <185308.rc939253618@nixpkgs.nixlore.dev>
References: <185308@nixpkgs.nixlore.dev> <185308.rc939253618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185308#discussion_r943893466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/silice/default.nix b/pkgs/development/compilers/silice/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    make install
> +    mkdir -p $out/src
> +    cp -ar ../{bin,frameworks,lib} $out/
> +    cp -ar ../src/libs $out/src/
> +  '';

It must be at $out/src? I would prefer if we could fix that.
