From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-to-sqlite: init at 2.8.2
Date: Fri, 11 Jun 2021 08:33:42 +0000
Message-ID: <126563.rc649795794@nixpkgs.nixlore.dev>
In-Reply-To: <126563.patch.10994f48f403@nixpkgs.nixlore.dev>
References: <126563@nixpkgs.nixlore.dev> <126563.patch.10994f48f403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126563#discussion_r649795794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2797,8 +2797,10 @@ in {
>  
>    github3_py = callPackage ../development/python-modules/github3_py { };
>  
> -  github-webhook = callPackage ../development/python-modules/github-webhook { };
> +  github-to-sqlite = callPackage ../development/python-modules/github-to-sqlite { };
>  
> +  github-webhook = callPackage ../development/python-modules/github-webhook { };
> +

```suggestion

```
