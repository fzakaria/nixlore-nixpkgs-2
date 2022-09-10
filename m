From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 18:23:26 +0000
Message-ID: <189495.rc967687055@nixpkgs.nixlore.dev>
In-Reply-To: <189495.rc967682949@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev> <189495.rc967682949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#discussion_r967687055
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
> @@ -0,0 +1,59 @@
> [...]
> +    mkdir -p $out
> +    cp -r gen/Release/firebird/* $out
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "SQL relational database management system";
> +    downloadPage = "https://github.com/FirebirdSQL/firebird/";

I find this useful because I can copy and paste it.
