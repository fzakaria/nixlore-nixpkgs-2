From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lingua-franca: 0.1.0-alpha -> 0.1.0-beta
Date: Mon, 25 Apr 2022 00:03:55 +0000
Message-ID: <169205.rc857194575@nixpkgs.nixlore.dev>
In-Reply-To: <169205.patch.2c54c0602d73@nixpkgs.nixlore.dev>
References: <169205@nixpkgs.nixlore.dev> <169205.patch.2c54c0602d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169205#discussion_r857194575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "revol-xut";
> -    repo = "lingua-franca-nix-releases";
> -    rev = "d37bbfa530f0189c3e86ce0191134cdf42c6aec7";
> -    sha256 = "/qMBOjffvShCPcbh9rJ7aVgdgZQ1hilHakjLyEhSmgs=";
> +  src = fetchzip {
> +    url = "https://github.com/lf-lang/lingua-franca/releases/download/v${package_version}/lfc_${package_version}.zip";

```suggestion
    url = "https://github.com/lf-lang/lingua-franca/releases/download/v${version}/lfc_${version}.zip";
```
