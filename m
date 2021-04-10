From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sat, 10 Apr 2021 05:02:34 +0000
Message-ID: <115270.rc610997294@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc608453182@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc608453182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r610997294
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    make clean
> +    rm Makefile
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    cp kitsas $out/bin
> +    cp $src/kitsas.png $out/share

Ok, I copied this too into the `applications` directory.
