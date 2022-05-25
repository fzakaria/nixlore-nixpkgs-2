From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: 4.0.3 -> 5.0.0
Date: Wed, 25 May 2022 20:48:42 +0000
Message-ID: <174515.rc882103049@nixpkgs.nixlore.dev>
In-Reply-To: <174515.patch.b445957a81a7@nixpkgs.nixlore.dev>
References: <174515@nixpkgs.nixlore.dev> <174515.patch.b445957a81a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174515#discussion_r882103049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pls/default.nix b/pkgs/tools/misc/pls/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -  version = "4.0.3";
> +  version = "5.0.0";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "dhruvkb";
> -    repo = "pls";
> +    repo = pname;

I am not a fan of this as it makes it harder to copy source links together.
