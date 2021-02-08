From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *: sha256 = sha256-.. => hash = sha256-..
Date: Mon, 08 Feb 2021 16:40:01 +0000
Message-ID: <112388.rc572193961@nixpkgs.nixlore.dev>
In-Reply-To: <112388.patch.1d56931a851d@nixpkgs.nixlore.dev>
References: <112388@nixpkgs.nixlore.dev> <112388.patch.1d56931a851d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112388#discussion_r572193961
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10184,7 +10184,7 @@ let
>      version = "0.78";
>      src = fetchurl {
>        url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-0.78.tar.gz";
> -      sha256 = "sha256-P7UYhZd7hiGKiepC84yvvOWCO/SPqqLRhaGGwqNYNmw=";
> +      hash = "sha256-P7UYhZd7hiGKiepC84yvvOWCO/SPqqLRhaGGwqNYNmw=";

```suggestion
      sha256 = "sha256-P7UYhZd7hiGKiepC84yvvOWCO/SPqqLRhaGGwqNYNmw=";
```
