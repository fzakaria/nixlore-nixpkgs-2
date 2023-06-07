From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Wed, 07 Jun 2023 14:11:50 +0000
Message-ID: <198613.rc1221670848@nixpkgs.nixlore.dev>
In-Reply-To: <198613.r1467786613@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.r1467786613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1221670848
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/verovio/default.nix b/pkgs/tools/audio/verovio/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    patchShebangs .
> +    cmake ../cmake
> +    make -j 8
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

Missing `preInstall` hook.
