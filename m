From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Wed, 31 Aug 2022 14:56:51 +0000
Message-ID: <189123.rc959693125@nixpkgs.nixlore.dev>
In-Reply-To: <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r959693125
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
>  
>    server = "${caddy}/bin/caddy";
>    linkcheck = "${linkchecker}/bin/linkchecker";
> +  nixpkgs = pkgs.path;

```suggestion
  nixpkgs = pkgs.path;
```

I'm finding this broad use odd. Maybe it is missing a wrapper for some specific libs?
Would be nice to check with someone with better knowledge...

@SuperSandro2000 Thoughts?
