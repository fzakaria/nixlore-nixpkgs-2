From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioperl: init at 1.7.8
Date: Wed, 10 Aug 2022 07:53:42 +0000
Message-ID: <185691.rc942136350@nixpkgs.nixlore.dev>
In-Reply-To: <185691.rc940923107@nixpkgs.nixlore.dev>
References: <185691@nixpkgs.nixlore.dev> <185691.rc940923107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185691#discussion_r942136350
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1521,6 +1521,27 @@ let
>      };
>    };
>  
> +  BioPerl = buildPerlPackage {

Ah right, its built with Dist::Zilla - a bit odd to use Module::Build here, but that's an upstream thing 😸
