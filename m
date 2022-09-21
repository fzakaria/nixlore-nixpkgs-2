From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 17:22:13 +0000
Message-ID: <180724.rc976802812@nixpkgs.nixlore.dev>
In-Reply-To: <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r976802812
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
> @@ -1,25 +1,39 @@
> [...]
> +    mirage-random
> +    mirage-time
>      tcpip
>    ];
> +  doCheck = false;
>  
> -  meta = happy-eyeballs.meta // {
> +  meta =  happy-eyeballs.meta // {

```suggestion
  meta = happy-eyeballs.meta // {
```
just a blank space
