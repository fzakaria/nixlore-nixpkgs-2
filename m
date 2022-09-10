From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 19:30:27 +0000
Message-ID: <189495.rc967694184@nixpkgs.nixlore.dev>
In-Reply-To: <189495.rc967682920@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev> <189495.rc967682920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#discussion_r967694184
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "SQL relational database management system";
> +    downloadPage = "https://github.com/FirebirdSQL/firebird/";
> +    homepage = "https://firebirdsql.org/";
> +    changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";

Done
