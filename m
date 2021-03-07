From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:21:58 +0000
Message-ID: <115339.rc589053347@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.80efe007eb8d@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.80efe007eb8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589053347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28374,6 +28381,8 @@ in
>  
>    monosat = callPackage ../applications/science/logic/monosat {};
>  
> +  naproche = callPackage ../applications/science/logic/naproche {};

```suggestion
  naproche = callPackage ../applications/science/logic/naproche { };
```
