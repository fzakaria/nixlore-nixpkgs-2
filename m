From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcov: 38 -> 41
Date: Wed, 15 Mar 2023 08:51:26 +0000
Message-ID: <220464.rc1136716713@nixpkgs.nixlore.dev>
In-Reply-To: <220464.rc1136207887@nixpkgs.nixlore.dev>
References: <220464@nixpkgs.nixlore.dev> <220464.rc1136207887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220464#discussion_r1136716713
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/kcov/default.nix b/pkgs/development/tools/analysis/kcov/default.nix
> @@ -10,34 +10,23 @@
> [...]
> -        sha256 = "sha256-6LoIo2/yMUz8qIpwJVcA3qZjjF+8KEM1MyHuyHsQD38=";
> +        sha256 = "sha256-Kit4Yn5Qeg3uAc6+RxwlVEhDKN6at+Uc7V38yhDPrAY=";
>        };
>  
> -      patches = [
> -        # Pull upstream patch for binutils-2/39 support:
> -        #   https://github.com/SimonKagstrom/kcov/pull/383
> -        (fetchpatch {

Done
