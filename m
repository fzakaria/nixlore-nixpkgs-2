From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileMap: add perlPreHook for $LD override
Date: Wed, 10 Mar 2021 10:03:46 +0000
Message-ID: <115672.rc591302822@nixpkgs.nixlore.dev>
In-Reply-To: <115672.rc591261672@nixpkgs.nixlore.dev>
References: <115672@nixpkgs.nixlore.dev> <115672.rc591261672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115672#discussion_r591302822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8016,6 +8016,7 @@ let
>        url = "mirror://cpan/authors/id/L/LE/LEONT/File-Map-0.67.tar.gz";
>        sha256 = "1hpv4aprgypjxjx1kzbjnf6r29a98rw7mndlinixzk62vyz5sy0j";
>      };
> +    perlPreHook = "export LD=$CC";

If it does not break other platforms there is no need to make it darwin only.
