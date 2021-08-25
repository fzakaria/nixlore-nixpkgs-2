From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 19:19:20 +0000
Message-ID: <133753.rc696045065@nixpkgs.nixlore.dev>
In-Reply-To: <133753.rc695887981@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.rc695887981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r696045065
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

Ah i see so `buildPerlModule` handles those cases, ill change all of these around
