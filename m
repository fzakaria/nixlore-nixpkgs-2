From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Wed, 20 Jan 2021 19:32:28 +0000
Message-ID: <109917.rc561223933@nixpkgs.nixlore.dev>
In-Reply-To: <109917.rc560977711@nixpkgs.nixlore.dev>
References: <109917@nixpkgs.nixlore.dev> <109917.rc560977711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917#discussion_r561223933
X-GitHub-Login: greizgh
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

There is already a separate commit to add add myself to the maintainer so I'm not sure what you mean here?
Do you want a commit *after* the one creating the package to append to the maintainers list?
