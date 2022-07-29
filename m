From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.22.2 -> 2.23.11
Date: Fri, 29 Jul 2022 17:49:35 +0000
Message-ID: <182614.rc933495425@nixpkgs.nixlore.dev>
In-Reply-To: <182614.patch.86b8a379c11f@nixpkgs.nixlore.dev>
References: <182614@nixpkgs.nixlore.dev> <182614.patch.86b8a379c11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182614#discussion_r933495425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34826,7 +34826,7 @@ with pkgs;
>  
>    lguf-brightness = callPackage ../misc/lguf-brightness { };
>  
> -  lilypond = callPackage ../misc/lilypond { guile = guile_1_8; };
> +  lilypond = callPackage ../misc/lilypond { guile = guile_2_2; };

```suggestion
  lilypond = callPackage ../misc/lilypond { };
```
that is the default guile version
