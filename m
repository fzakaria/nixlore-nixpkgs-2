From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 12:13:41 +0000
Message-ID: <124435.rc639666383@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639263395@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639263395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639666383
X-GitHub-Login: pstn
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

Checked with upstream. No dependency on openssl is to be found.
