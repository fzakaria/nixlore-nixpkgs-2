From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Wed, 10 Aug 2022 17:02:01 +0000
Message-ID: <185767.rc942695406@nixpkgs.nixlore.dev>
In-Reply-To: <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev> <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#discussion_r942695406
X-GitHub-Login: winterqt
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

That's not the correct URL (404s), maybe it'd be best to link to the [main `pgx` project page](https://github.com/tcdi/pgx)? Or you could link to the correct URL, https://github.com/tcdi/pgx/tree/master/cargo-pgx. Your call.
