From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mix2nix support
Date: Mon, 10 May 2021 07:22:05 +0000
Message-ID: <122415.rc629104035@nixpkgs.nixlore.dev>
In-Reply-To: <122415.rc629056593@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev> <122415.rc629056593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415#discussion_r629104035
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,100 @@
> [...]
> +    name = "${name}-${version}";
> +    inherit version;
> +
> +    dontStrip = true;
> +
> +    inherit src;
> +
> +    MIXENV = mixEnv;

Exactly!
