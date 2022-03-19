From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Sat, 19 Mar 2022 09:35:02 +0000
Message-ID: <164697.rc830463383@nixpkgs.nixlore.dev>
In-Reply-To: <164697.rc830071066@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev> <164697.rc830071066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#discussion_r830463383
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://dl.pstmn.io/download/version/${version}/linux64";
> +    sha256 = "sha256-pA3gT4xoIWhajY03JzVgHK5KyTx1uH6gyasuLTdt6cM=";
> +    name = "${pname}.tar.gz";
> +  };
> +
> +  dontBuild = true; # nothing to build

Jep, I did not have a look at the linux derivation because I didn't want to change/improve it in this pr. I'll add it.
