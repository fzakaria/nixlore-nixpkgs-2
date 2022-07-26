From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Tue, 26 Jul 2022 19:05:39 +0000
Message-ID: <182862.rc930321043@nixpkgs.nixlore.dev>
In-Reply-To: <182862.rc929435006@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.rc929435006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r930321043
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-2mE26ES+fYSWdfMr8uTsX2VVGTNMDQ9MXEk5E/L95UI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    glib
> +    gtk4

Was that with `strictDeps = true`?
