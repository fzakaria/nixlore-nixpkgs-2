From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Mon, 12 Feb 2024 08:03:56 +0000
Message-ID: <184779.rc1485837537@nixpkgs.nixlore.dev>
In-Reply-To: <184779.r1874685528@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev> <184779.r1874685528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r1485837537
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dirbuster/default.nix b/pkgs/tools/security/dirbuster/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    for f in "${binaryDist}/share/dirbuster/*"; do
> +      ln -s $f $out/share/dirbuster/
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Missing `meta.mainProgram` attribute
