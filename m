From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 01:36:01 +0000
Message-ID: <188035.rc953243220@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953049236@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953049236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953243220
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> [...]
> +    { modules ? pwd + "/gomod2nix.toml"
> +    , src ? pwd
> +    , pwd ? null
> +    , nativeBuildInputs ? [ ]
> +    , allowGoReference ? false
> +    , meta ? { }
> +    , passthru ? { }
> +    , tags ? [ ]

ldflags doesn't need to be explicit, but I'll add it to the function signature for good measure.
