From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sun, 16 Jul 2023 18:29:53 +0000
Message-ID: <243459.rc1264726062@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.d8e740ab9ebb@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.d8e740ab9ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264726062
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    async-timeout
> +    deprecated
> +    typing-extensions
> +    packaging
> +    pympler
> +    wrapt
> +    versioneer
> +  ] ++ versioneer.optional-dependencies.toml;

This includes `nativeBuildInputs`. https://github.com/alisaifee/coredis/blob/master/pyproject.toml#L3-L9
