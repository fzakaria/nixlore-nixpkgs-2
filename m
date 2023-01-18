From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] home-assistant: 2023.1.4 -> 2023.1.5
Date: Wed, 18 Jan 2023 21:01:20 +0000
Message-ID: <211210.rc1080551629@nixpkgs.nixlore.dev>
In-Reply-To: <211210.rc1073993451@nixpkgs.nixlore.dev>
References: <211210@nixpkgs.nixlore.dev> <211210.rc1073993451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211210#discussion_r1080551629
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -15,18 +19,38 @@
> [...]
> -    hash = "sha256-rWrbHHcJMahaUV8+YuKkZUhdboNFUK9btjvdg74lCxc=";
> +    leaveDotGit = true;
> +    hash = "sha256-Ya9gLQXTOtGTY3+AyF7Ls01a3r7R9SESq2qDRFjrd5M=";
>    };
>  
> +  nativeBuildInputs = [
> +    cython
> +    gitMinimal

Due to https://github.com/dask/fastparquet/blob/main/setup.py#L47
