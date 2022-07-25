From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Mon, 25 Jul 2022 18:26:59 +0000
Message-ID: <182432.rc929177056@nixpkgs.nixlore.dev>
In-Reply-To: <182432.rc929085626@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.rc929085626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r929177056
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    mkdir -p $out/lib/ladybird
> +    cp -d _deps/lagom-build/*.so* $out/lib/ladybird/
> +    runHook postInstall
> +  '';
> +
> +  # Patch rpaths
> +  preFixup = ''
> +    for f in $out/bin/ladybird $out/lib/ladybird/*.so; do

I'll just add a link to the issue in a comment. Will you open it or do you want me to do it?
