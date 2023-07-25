From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlboiler-crbd: init at unstable-2022-06-12
Date: Tue, 25 Jul 2023 10:04:40 +0000
Message-ID: <198261.rc1273305333@nixpkgs.nixlore.dev>
In-Reply-To: <198261.patch.887828e3ca3c@nixpkgs.nixlore.dev>
References: <198261@nixpkgs.nixlore.dev> <198261.patch.887828e3ca3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198261#discussion_r1273305333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlboiler-crdb/default.nix b/pkgs/development/tools/database/sqlboiler-crdb/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  doCheck = false; # requires a running testdb
> +
> +  meta = with lib; {
> +    description = "CockroachDB generator for usage with SQLBoiler";
> +    homepage = https://github.com/glerchundi/sqlboiler-crdb/;
> +    maintainers = with maintainers; [ dgollings ];
> +    platforms = platforms.linux ++ platforms.darwin;

Use `platforms.unix`.
