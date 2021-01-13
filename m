From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimserver: add perlPackages.NetHTTPSNB as a dependency
Date: Wed, 13 Jan 2021 17:57:29 +0000
Message-ID: <109299.rc556721440@nixpkgs.nixlore.dev>
In-Reply-To: <109299.patch.b8bd0dbfc318@nixpkgs.nixlore.dev>
References: <109299@nixpkgs.nixlore.dev> <109299.patch.b8bd0dbfc318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109299#discussion_r556721440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15106,6 +15106,23 @@ let
> [...]
> +      sha256 = "0kwc4z8pqnbc396wjnlgdmri10zdh91f2bi6saxkpfjzlm7wysba";
> +    };
> +    propagatedBuildInputs = [ URI ];
> +    __darwinAllowLocalNetworking = true;
> +    meta = {
> +      homepage = "https://github.com/olegwtf/p5-Net-HTTPS-NB/blob/master/lib/Net/HTTPS/NB.pm";
> +      description = "Non-blocking HTTPS client";
> +      license = stdenv.lib.licenses.artistic1; /* source states "you can redistribute it and/or modify it under the same terms as Perl itself" */

```suggestion
      # source states "you can redistribute it and/or modify it under the same terms as Perl itself"
      license = stdenv.lib.licenses.artistic1; /*  */
```
