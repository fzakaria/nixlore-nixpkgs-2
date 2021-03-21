From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Sun, 21 Mar 2021 04:06:11 +0000
Message-ID: <114190.rc598217169@nixpkgs.nixlore.dev>
In-Reply-To: <114190.patch.68a0db82b7c3@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev> <114190.patch.68a0db82b7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#discussion_r598217169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -150,6 +150,11 @@ in
>  
>    alda = callPackage ../development/interpreters/alda { };
>  
> +  ags = callPackage ../games/ags {
> +    inherit (xorg) libXext libXxf86vm ;
> +    inherit (pkgs.xorg) libX11 ;

```suggestion
    inherit (xorg) libX11 libXext libXxf86vm ;
```
