From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argparse: init at 2.6
Date: Fri, 29 Jul 2022 20:12:45 +0000
Message-ID: <183713.rc933587319@nixpkgs.nixlore.dev>
In-Reply-To: <183713.patch.017cfa4a631b@nixpkgs.nixlore.dev>
References: <183713@nixpkgs.nixlore.dev> <183713.patch.017cfa4a631b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183713#discussion_r933587319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17043,6 +17043,8 @@ with pkgs;
>    aravis = callPackage ../development/libraries/aravis { };
>  
>    arb = callPackage ../development/libraries/arb {};
> +    
> +  argparse = callPackage ../development/libraries/argparse {};

```suggestion
  argparse = callPackage ../development/libraries/argparse { };
```
