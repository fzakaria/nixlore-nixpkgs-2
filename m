From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Mon, 15 Mar 2021 08:31:33 +0000
Message-ID: <116334.rc594134907@nixpkgs.nixlore.dev>
In-Reply-To: <116334.rc593939868@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.rc593939868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r594134907
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,85 @@
> [...]
> +${graknHome}/grakn \$@; 
> +            " > $out/grakn
> +        
> +        # make grakn executable
> +        chmod +x $out/grakn
> +        '';
> +
> +    doCheck = true;

where should i run which tests?
this is my first time contributing to nixpkgs; I tried to follow the contributing guideline and two different guides to create a package and I am not quite sure which tests you refer to here?
