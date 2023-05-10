From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-risczero: init at 0.14.0
Date: Wed, 10 May 2023 17:10:49 +0000
Message-ID: <230482.rc1190194489@nixpkgs.nixlore.dev>
In-Reply-To: <230482.rc1189164317@nixpkgs.nixlore.dev>
References: <230482@nixpkgs.nixlore.dev> <230482.rc1189164317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230482#discussion_r1190194489
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-risczero/default.nix b/pkgs/development/tools/rust/cargo-risczero/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];

Added this and `darwin` to the package inputs, builds and seems to work on mac x86 now.
