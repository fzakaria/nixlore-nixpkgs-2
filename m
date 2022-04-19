From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lingua-franca: 0.1.0-alpha -> 0.1.0-beta
Date: Tue, 19 Apr 2022 15:58:05 +0000
Message-ID: <169205.rc853240137@nixpkgs.nixlore.dev>
In-Reply-To: <169205.patch.2c54c0602d73@nixpkgs.nixlore.dev>
References: <169205@nixpkgs.nixlore.dev> <169205.patch.2c54c0602d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169205#discussion_r853240137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -1,14 +1,12 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "revol-xut";
> -    repo = "lingua-franca-nix-releases";
> -    rev = "d37bbfa530f0189c3e86ce0191134cdf42c6aec7";
> -    sha256 = "/qMBOjffvShCPcbh9rJ7aVgdgZQ1hilHakjLyEhSmgs=";
> +  src = fetchzip {
> +    url = "https://github.com/lf-lang/lingua-franca/releases/download/v0.1.0-beta/lfc_0.1.0-beta.zip";

Please substitute the version string and change the version to `0.1.0-beta`.
