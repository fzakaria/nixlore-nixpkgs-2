From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.citus: init at 11.0.6
Date: Thu, 15 Sep 2022 06:26:27 +0000
Message-ID: <191204.rc971574147@nixpkgs.nixlore.dev>
In-Reply-To: <191204.patch.f704784d84f4@nixpkgs.nixlore.dev>
References: <191204@nixpkgs.nixlore.dev> <191204.patch.f704784d84f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191204#discussion_r971574147
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev    = "refs/tags/v${version}";
> +    sha256 = "zBygZLaFUnAkDEgrdeGwnWl1y+gIK4JWmB7gW482xx8=";
> +  };
> +
> +  buildInputs = [ postgresql curl lz4 ];
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  installPhase = ''

```suggestion
  preInstall = ''
```
