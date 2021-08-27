From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Fri, 27 Aug 2021 08:54:22 +0000
Message-ID: <133753.rc697270915@nixpkgs.nixlore.dev>
In-Reply-To: <133753.rc695890470@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.rc695890470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r697270915
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -23876,6 +24433,22 @@ let
>      };
>    };
>  
> +  XMLRules = buildPerlPackage {

tested this and it worked with `buildPerlModule` :)
