From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grapejuice: 7.8.3 -> 7.14.4
Date: Sat, 19 Aug 2023 01:30:02 +0000
Message-ID: <250064.rc1298984266@nixpkgs.nixlore.dev>
In-Reply-To: <250064.patch.b33de2708f7e@nixpkgs.nixlore.dev>
References: <250064@nixpkgs.nixlore.dev> <250064.patch.b33de2708f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250064#discussion_r1298984266
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -19,13 +19,13 @@
> [...]
> +  version = "7.14.4";
>  
>    src = fetchFromGitLab {
>      owner = "BrinkerVII";
>      repo = "grapejuice";
>      rev = "v${version}";
> -    sha256 = "sha256-jNh3L6JDuJryFpHQaP8UesBmepmJopoHxb/XUfOwZz4=";
> +    sha256 = "sha256-CWTnofJXx9T/hGXx3rdephXHjpiVRdFEJQ1u2v6n7yo=";

```suggestion
    hash = "sha256-CWTnofJXx9T/hGXx3rdephXHjpiVRdFEJQ1u2v6n7yo=";
```
