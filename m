From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux-sessionizer: init at 0.2.0
Date: Wed, 29 Mar 2023 17:54:21 +0000
Message-ID: <221798.rc1152301772@nixpkgs.nixlore.dev>
In-Reply-To: <221798.rc1151181378@nixpkgs.nixlore.dev>
References: <221798@nixpkgs.nixlore.dev> <221798.rc1151181378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221798#discussion_r1152301772
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoSha256 = "sha256-3DyLYegAzNbPpW6MUIDLm1QUqmGg8zH0Ps1dbdaSezs=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +  meta = with lib; {
> +    description = "The fastest way to manage projects as tmux sessions";

added!
