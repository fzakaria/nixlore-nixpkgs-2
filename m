From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Fri, 22 Jan 2021 08:49:40 +0000
Message-ID: <109917.rc562475814@nixpkgs.nixlore.dev>
In-Reply-To: <109917.rc560977711@nixpkgs.nixlore.dev>
References: <109917@nixpkgs.nixlore.dev> <109917.rc560977711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917#discussion_r562475814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description =
> +      "SQLx's associated command-line utility for managing databases, migrations, and enabling offline mode with sqlx::query!() and friends.";
> +    homepage = "https://github.com/launchbadge/sqlx";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ greizgh ];

> There is already a separate commit to add add myself to the maintainer so I'm not sure what you mean here?

I exactly meant this.
