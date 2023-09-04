From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coffeescript: use buildNpmPackage
Date: Mon, 04 Sep 2023 13:12:05 +0000
Message-ID: <250008.rc1314933760@nixpkgs.nixlore.dev>
In-Reply-To: <250008.rc1314074475@nixpkgs.nixlore.dev>
References: <250008@nixpkgs.nixlore.dev> <250008.rc1314074475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250008#discussion_r1314933760
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/coffeescript/default.nix b/pkgs/development/compilers/coffeescript/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "A little language that compiles into JavaScript";
> +    homepage = "https://github.com/jashkenas/coffeescript";
> +    license = lib.licenses.mit;
> +    mainProgram = "coffee";
> +    maintainers = with lib.maintainers; [ ];

sure - i'm not a coffeescript user though :)
