From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Mon, 03 May 2021 17:59:27 +0000
Message-ID: <121546.rc625261903@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc625151386@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc625151386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r625261903
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,98 @@
> [...]
>    pname = "firebird";
>  
> -  # enableParallelBuilding = false; build fails
> +  meta = with lib; {
> +    description = "SQL relational database management system";
> +    homepage = "https://firebirdsql.org/";
> +    changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";
> +    license = [ "IDPL" "Interbase-1.0" ];

At: https://www.firebirdsql.org/en/interbase-public-license/
It claims to be a derivative of Mozilla Public License V1.1.
As I'm no expert on this, I'd prefer to leave it as it is.
