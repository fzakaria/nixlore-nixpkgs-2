From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Mon, 15 Mar 2021 08:32:30 +0000
Message-ID: <116334.rc594135491@nixpkgs.nixlore.dev>
In-Reply-To: <116334.rc593939942@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.rc593939942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r594135491
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,85 @@
> [...]
> +                then macSrc
> +                else linuxSrc ;
> +
> +    buildDepends = [ openjdk ]; # grakn runs on java
> +
> +    buildPhase = ''
> +        graknFile=./${graknDir}/grakn
> +

why should this be removed?
i use this in lines 40,41,42,43 to avoid spelling mistakes
