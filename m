From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rex: init at 1.13.4
Date: Thu, 09 Jun 2022 17:31:21 +0000
Message-ID: <173454.rc893781503@nixpkgs.nixlore.dev>
In-Reply-To: <173454.patch.4f0cf3d6787d@nixpkgs.nixlore.dev>
References: <173454@nixpkgs.nixlore.dev> <173454.patch.4f0cf3d6787d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173454#discussion_r893781503
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1329,6 +1329,21 @@ let
> [...]
>  
> +  AWSSignature4 = perlPackages.buildPerlModule {
> +    pname = "AWS-Signature4";
> +    version = "1.02";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LD/LDS/AWS-Signature4-1.02.tar.gz";
> +      sha256 =
> +        "20bbc16cb3454fe5e8cf34fe61f1a91fe26c3f17e449ff665fcbbb92ab443ebd";

```suggestion
      sha256 = "20bbc16cb3454fe5e8cf34fe61f1a91fe26c3f17e449ff665fcbbb92ab443ebd";
```
Pls put this on one line, as it will (currently) confuse some tooling that depends on parsing this file.
