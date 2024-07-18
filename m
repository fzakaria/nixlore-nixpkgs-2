From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Thu, 18 Jul 2024 16:17:54 +0000
Message-ID: <198613.rc1683144878@nixpkgs.nixlore.dev>
In-Reply-To: <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1683144878
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    cd tools
> +    patchShebangs .
> +    cmake ../cmake
> +    make -j 8
> +
> +    runHook postBuild
> +  '';

I'm not sure about this part. I'm pretty sure that this can be simplified.
