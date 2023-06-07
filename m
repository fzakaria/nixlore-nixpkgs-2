From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresml: init at 2.5.1
Date: Wed, 07 Jun 2023 09:42:51 +0000
Message-ID: <227858.rc1221280707@nixpkgs.nixlore.dev>
In-Reply-To: <227858.rc1220724212@nixpkgs.nixlore.dev>
References: <227858@nixpkgs.nixlore.dev> <227858.rc1220724212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227858#discussion_r1221280707
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgml/default.nix b/pkgs/servers/sql/postgresql/ext/pgml/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    longDescription = "An is an end-to-end machine learning system. It enables you to train models and make online predictions using only SQL, without your data ever leaving your favorite database. ";

Thanks!
