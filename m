From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pep8-naming: 0.13.1 -> 0.13.2
Date: Sun, 21 Aug 2022 19:00:41 +0000
Message-ID: <187724.rc950887066@nixpkgs.nixlore.dev>
In-Reply-To: <187724.patch.a23b611b1220@nixpkgs.nixlore.dev>
References: <187724@nixpkgs.nixlore.dev> <187724.patch.a23b611b1220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187724#discussion_r950887066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep8-naming/default.nix b/pkgs/development/python-modules/pep8-naming/default.nix
> @@ -8,24 +8,15 @@
> [...]
> -    sha256 = "sha256-NG4hLZcOMKprUyMnzkHRmUCFGyYgvT6ydBQNpgWE9h0=";
> +    sha256 = "sha256-Pr8c4E2momUKv+mwwX4rLZoSJb7H8HAZUaszPR2HK9c=";
>    };
>  
> -  patches = [
> -    # Fixes tests for flake8 => 5
> -    # Remove on next release
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
