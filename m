From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Thu, 11 Aug 2022 06:26:52 +0000
Message-ID: <185767.rc943132338@nixpkgs.nixlore.dev>
In-Reply-To: <185767.rc942695406@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev> <185767.rc942695406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#discussion_r943132338
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
> +
> +  buildAndTestSubdir = "cargo-pgx";
> +
> +  meta = with lib; {
> +    description = "Cargo subcommand for ‘pgx’ to make Postgres extension development easy";
> +    homepage = "https://github.com/tcdi/pgx/cargo-pgx";

I would link to the versioned version of that page.
