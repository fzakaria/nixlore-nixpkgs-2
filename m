From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 19:28:27 +0000
Message-ID: <133753.rc696051196@nixpkgs.nixlore.dev>
In-Reply-To: <133753.rc695887981@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.rc695887981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r696051196
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4716,6 +4850,22 @@ let
>      };
>    };
>  
> +  DataDumperAutoEncode = buildPerlPackage {

Does this only remove the need to remove `Module Build` from the buildInputs or does it handle all Module Build Modules
eg this package uses

`[ ModuleBuildPluggable ModuleBuildPluggableCPANfile ModuleBuild ];`

would using `buildPerlModule` remove the need for specifying any buildInputs?
