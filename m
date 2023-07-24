From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.7 -> 1.9.8 and redo package
Date: Mon, 24 Jul 2023 18:17:08 +0000
Message-ID: <245170.rc1272600775@nixpkgs.nixlore.dev>
In-Reply-To: <245170.rc1272590131@nixpkgs.nixlore.dev>
References: <245170@nixpkgs.nixlore.dev> <245170.rc1272590131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245170#discussion_r1272600775
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-4TPc9J9u0rO9WfZVbFWwVAM5WY3n5zJdhIlNYiZNRoM=";
> +  };
>  
> -  packageJSON = ./package.json;
> -  yarnFlags = [ "--production" ];
> +in stdenv.mkDerivation rec {

I don't know if I will have time in the next couple of days, if anyone is interested, they can just push the branch so this gets through faster
