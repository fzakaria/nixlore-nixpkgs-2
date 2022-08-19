From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zonemaster-cli: init at 4.0.1
Date: Fri, 19 Aug 2022 09:46:30 +0000
Message-ID: <187052.rc950015310@nixpkgs.nixlore.dev>
In-Reply-To: <187052.patch.213d35b0dd18@nixpkgs.nixlore.dev>
References: <187052@nixpkgs.nixlore.dev> <187052.patch.213d35b0dd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187052#discussion_r950015310
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -26049,6 +26091,90 @@ let
> [...]
> +    };
> +    propagatedBuildInputs = [
> +      JSONXS
> +      MooseXGetopt
> +      TextReflow
> +      ZonemasterEngine
> +      ZonemasterLDNS
> +      libintlperl

```suggestion
      libintl-perl
```

```
error: undefined variable 'libintlperl'

       at /home/sgo/.cache/nixpkgs-review/pr-187052/nixpkgs/pkgs/top-level/perl-packages.nix:26122:7:

        26121|       ZonemasterLDNS
        26122|       libintlperl
             |       ^
        26123|     ];
(use '--show-trace' to show detailed location information)

```
