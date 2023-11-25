From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad-testing: init at 7.0-2024-01-07
Date: Sat, 25 Nov 2023 16:15:52 +0000
Message-ID: <255271.rc1405159609@nixpkgs.nixlore.dev>
In-Reply-To: <255271.rc1405142125@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev> <255271.rc1405142125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271#discussion_r1405159609
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -75,7 +78,9 @@
>  # }
>  
>  let
> -  baseName = if (stable) then "kicad" else "kicad-unstable";
> +  baseName = if (testing) then "kicad-testing"
> +    else if (stable) then "kicad"
> +    else "kicad-unstable";

i test that in base.nix, pinged you over there
