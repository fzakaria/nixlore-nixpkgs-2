From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.8.9 -> 1.9.2
Date: Mon, 24 Oct 2022 21:48:30 +0000
Message-ID: <192118.rc1003801293@nixpkgs.nixlore.dev>
In-Reply-To: <192118.patch.00b57fb2c097@nixpkgs.nixlore.dev>
References: <192118@nixpkgs.nixlore.dev> <192118.patch.00b57fb2c097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192118#discussion_r1003801293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -1,36 +1,34 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Dummerle";
>      repo = "Rare";
> -    rev = version;
> -    sha256 = "sha256-2l8Id+bA5Ugb8+3ioiZ78dUtDusU8cvZEAMhmYBcJFc=";
> -    fetchSubmodules = true;
> +    # Use `version` next time, the 1.9.1 tag has the wrong placement

Is the 1.9.2 tag correct?
