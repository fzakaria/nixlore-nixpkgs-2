From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 22:59:24 +0000
Message-ID: <124435.rc639263395@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639263395
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/conduit/default.nix b/pkgs/servers/conduit/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "famedly";
> +    repo = pname;
> +    rev = "1aec80c57c02ef17475436c530b2ac2bc947b923";
> +    sha256 = "sha256-bz+afiRaGQ5wHRVzEXNoaFuS36JU9sOGjQ/7xQtl458=";
> +  };
> +  cargoSha256 = "sha256-lhoJNOWxwQ8LuRgv8clYWwyn/RS8mOGvfGp3yuvSj7I=";
> +

A previous package by @piegames used openssl, is that not the case anymore?

https://github.com/piegamesde/nur-packages/blob/master/pkgs/matrix-conduit.nix
