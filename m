From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 10 Oct 2022 22:59:55 +0000
Message-ID: <186462.rc991689814@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r991689814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +# This version of bio::DB::bigfile is suited for ENSEMBL VEP
> +# See https://www.ensembl.org/info/docs/tools/vep/script/vep_download.html#bigfile
> +
> +# Even though there is a kent package on nix, we have to override it to an older version
> +let
> +  kent335 = pkgs.kent.overrideAttrs (old: rec {
> +    version = "335";
> +    name = "kent" ;

```suggestion
    pname = "kent";
    version = "335";
```
