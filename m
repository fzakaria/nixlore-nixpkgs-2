From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Sun, 10 Sep 2023 09:54:34 +0000
Message-ID: <246515.rc1320737461@nixpkgs.nixlore.dev>
In-Reply-To: <246515.patch.c95192b9962b@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev> <246515.patch.c95192b9962b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#discussion_r1320737461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -71,11 +74,11 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A lightweight and flexible command-line JSON processor";
> -    homepage = "https://stedolan.github.io/jq/";
> +    homepage = "https://jqlang.github.io/jq/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ raskin globin artturin ];
> +    maintainers = with maintainers; [ raskin globin artturin ncfavier ];

```suggestion
    maintainers = with maintainers; [ raskin artturin ncfavier ];
```
I would suggest to remove the least active maintainer to not have diffusion of responsibility
