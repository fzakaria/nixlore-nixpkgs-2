From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.spawn: 0.13.0 -> 0.15
Date: Sun, 13 Feb 2022 16:00:08 +0000
Message-ID: <159676.rc805355871@nixpkgs.nixlore.dev>
In-Reply-To: <159676.patch.685352d717f6@nixpkgs.nixlore.dev>
References: <159676@nixpkgs.nixlore.dev> <159676.patch.685352d717f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159676#discussion_r805355871
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
> @@ -773,9 +773,9 @@ with self;
>  
>    spawn = janePackage {
>      pname = "spawn";
> -    version = "0.13.0";
> +    version = "0.15";

Nit:
```suggestion
    version = "0.15.0";
```
since this is a bot PR, can be a follow-up
