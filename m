From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dev agda shellfor
Date: Fri, 06 Aug 2021 08:04:50 +0000
Message-ID: <98087.rc684033693@nixpkgs.nixlore.dev>
In-Reply-To: <98087.patch.d8bbffef9624@nixpkgs.nixlore.dev>
References: <98087@nixpkgs.nixlore.dev> <98087.patch.d8bbffef9624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98087#discussion_r684033693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -158,6 +158,26 @@ This can be overridden.
> [...]
>  
> +## Creating a development environment {#creating-a-development-environment}
> +
> +You can create a `nix-shell` containing `agda` with all dependency libraries with the function `agdaPackages.shellFor`.
> +Assuming that you have already created an agda package `mypkg` using `agdaPackages.mkDerivation`,
> +create a file `shell.nix` containing:
> +
> +```

````suggestion
```nix
````
