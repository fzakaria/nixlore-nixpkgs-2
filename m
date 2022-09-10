From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 19:51:18 +0000
Message-ID: <189495.rc967696264@nixpkgs.nixlore.dev>
In-Reply-To: <189495.rc967682880@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev> <189495.rc967682880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#discussion_r967696264
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "SQL relational database management system";
> +    downloadPage = "https://github.com/FirebirdSQL/firebird/";
> +    homepage = "https://firebirdsql.org/";
> +    changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";
> +    license = [ "IDPL" "Interbase-1.0" ];

> This license is essentially a rebranded version of MPL-1.1, but with some important changes. A new AMENDMENTS section is introduced, which includes an advertisement clause, non-endorsement and no-trademark clauses, as well as product/project naming rules. These changes are summarised in the new §6.4 where it is also explicitly stated that the license is a modificaton on MPL-1.1.

https://spdx.org/licenses/Interbase-1.0.html
