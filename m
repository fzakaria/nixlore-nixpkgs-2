From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-workspaces: init at 0.2.34
Date: Fri, 22 Jul 2022 02:44:37 +0000
Message-ID: <181792.rc927243081@nixpkgs.nixlore.dev>
In-Reply-To: <181792.patch.78f4f959281f@nixpkgs.nixlore.dev>
References: <181792@nixpkgs.nixlore.dev> <181792.patch.78f4f959281f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181792#discussion_r927243081
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-workspaces/default.nix b/pkgs/development/tools/rust/cargo-workspaces/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoSha256 = "sha256-vZyodSxQd89dyaw4lr8vsbNjztXhFVgD0FcBP8KdPss=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  sourceRoot = "source/cargo-workspaces";
> +  doCheck = false;

Why skipping tests?
