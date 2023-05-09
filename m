From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-risczero: init at 0.14.0
Date: Tue, 09 May 2023 22:13:07 +0000
Message-ID: <230482.rc1189179960@nixpkgs.nixlore.dev>
In-Reply-To: <230482.rc1189164317@nixpkgs.nixlore.dev>
References: <230482@nixpkgs.nixlore.dev> <230482.rc1189164317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230482#discussion_r1189179960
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

Thanks, I left out darwin cause I didn't have a convenient way to test it, but I actually have access to a Macbook now so I'll make sure this works on mac and update
