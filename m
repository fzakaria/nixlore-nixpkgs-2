From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:02:14 +0000
Message-ID: <163582.rc824854698@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.6128e1515cbe@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.6128e1515cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824854698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/i3cat/default.nix b/pkgs/tools/misc/i3cat/default.nix
> @@ -1,17 +1,21 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-BxiiYzSjvXAMUQSUTKviLvrmGjkCLW6QPrgBBHvvF+Q=";
>    };
>  
>    goDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    homepage = "https://vincent-petithory.github.io/i3cat/";

We should also set the other meta things.
