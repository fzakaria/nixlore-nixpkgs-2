From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-workspaces: init at 0.2.34
Date: Tue, 09 Aug 2022 17:37:45 +0000
Message-ID: <181792.rc941619255@nixpkgs.nixlore.dev>
In-Reply-To: <181792.rc927243081@nixpkgs.nixlore.dev>
References: <181792@nixpkgs.nixlore.dev> <181792.rc927243081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181792#discussion_r941619255
X-GitHub-Login: cjab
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

Good question! After a bit of struggle tests are now running 😄.
