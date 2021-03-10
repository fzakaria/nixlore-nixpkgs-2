From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Wed, 10 Mar 2021 04:50:55 +0000
Message-ID: <115270.rc591035786@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc590723516@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc590723516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r591035786
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    cp kitsas $out/bin
> +    cp $src/kitsas.png $out/share
> +    cp $src/kitsas.desktop $out/share
> +  '';
> +
> +  enableParallelBuilding = true;

Ok removed this line now.
