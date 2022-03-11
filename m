From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:01:05 +0000
Message-ID: <163582.rc824853566@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.7b4607f83fd9@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.7b4607f83fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824853566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s3gof3r/default.nix b/pkgs/tools/networking/s3gof3r/default.nix
> @@ -1,17 +1,21 @@
> [...]
> +    rev = "31603a0dc94aefb822bfe2ceea75a6be6013b445";
> +    sha256 = "sha256-88C6c4DRD/4ePTO1+1YiI8ApXWE2uUlr07dDCxGzaoE=";
>    };
>  
>    goDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    homepage = "https://pkg.go.dev/github.com/rlmcpherson/s3gof3r";

We should also set the other meta things.
