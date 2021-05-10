From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mix2nix support
Date: Mon, 10 May 2021 05:26:27 +0000
Message-ID: <122415.rc629056593@nixpkgs.nixlore.dev>
In-Reply-To: <122415.patch.d70c0aa9e156@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev> <122415.patch.d70c0aa9e156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415#discussion_r629056593
X-GitHub-Login: ydlr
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

Does this need to be MIX_ENV for mix to recognize it and use it when compiling?
