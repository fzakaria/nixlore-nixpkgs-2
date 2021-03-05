From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: 426 -> 431
Date: Fri, 05 Mar 2021 23:59:30 +0000
Message-ID: <115164.rc588790253@nixpkgs.nixlore.dev>
In-Reply-To: <115164.patch.fea9710ec271@nixpkgs.nixlore.dev>
References: <115164@nixpkgs.nixlore.dev> <115164.patch.fea9710ec271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115164#discussion_r588790253
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -10,14 +10,14 @@
> [...]
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "hydrusnetwork";
>      repo = "hydrus";
> -    rev = "1acdc258e5bb2ae22f5eafaf3dac8d9265dba5e2";
> -    sha256 = "1snihd433hx36s6d5hsnq4qg0xs6ag4822lwm5fqak64n22ad2qb";
> +    rev = "50641ab95dda5f735f0d3c91e64bd10d5a11379b";

```suggestion
    rev = "v${version}";
```
https://github.com/hydrusnetwork/hydrus/releases/tag/v431
