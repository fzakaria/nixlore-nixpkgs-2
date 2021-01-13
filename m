From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimserver: add perlPackages.NetHTTPSNB as a dependency
Date: Wed, 13 Jan 2021 19:39:38 +0000
Message-ID: <109299.rc556781654@nixpkgs.nixlore.dev>
In-Reply-To: <109299.patch.b8bd0dbfc318@nixpkgs.nixlore.dev>
References: <109299@nixpkgs.nixlore.dev> <109299.patch.b8bd0dbfc318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109299#discussion_r556781654
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15106,6 +15106,28 @@ let
> [...]
> +    doCheck = false;
> +
> +    meta = {
> +      homepage = "https://github.com/olegwtf/p5-Net-HTTPS-NB/blob/master/lib/Net/HTTPS/NB.pm";
> +      description = "Non-blocking HTTPS client";
> +
> +      # source states "you can redistribute it and/or modify it under the same terms as Perl itself"
> +      license = stdenv.lib.licenses.artistic1;

```suggestion
      license = with lib.licenses; [ artistic1 gpl1Plus ];
```
