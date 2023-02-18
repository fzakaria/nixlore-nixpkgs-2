From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rivercarro: 0.1.4 -> 0.2.1
Date: Sat, 18 Feb 2023 01:53:31 +0000
Message-ID: <215719.rc1110485043@nixpkgs.nixlore.dev>
In-Reply-To: <215719.rc1109011438@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev> <215719.rc1109011438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719#discussion_r1110485043
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
> @@ -4,25 +4,27 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-lI1xU7Qw4+XmFLnFxVZvrAPMZs0SNStbcUPBqSYUBak=";
>    };
>  
>    nativeBuildInputs = [
>      pkg-config
>      river
>      wayland

moved wayland and river to buildInputs.
