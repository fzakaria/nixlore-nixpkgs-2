From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Sun, 30 Oct 2022 21:24:25 +0000
Message-ID: <196855.rc1008928443@nixpkgs.nixlore.dev>
In-Reply-To: <196855.rc1008590650@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.rc1008590650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1008928443
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [
> +    czmq
> +    glm
> +    libcbor
> +    nng
> +    mbedtls
> +    openxr-loader
> +    (SDL2.override { withStatic = true; })

The build scripts don't seem to find SDL2::SDLmain otherwise.
