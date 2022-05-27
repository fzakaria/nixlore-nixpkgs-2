From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl*Packages: Fix all packages
Date: Fri, 27 May 2022 15:32:27 +0000
Message-ID: <174722.rc883725511@nixpkgs.nixlore.dev>
In-Reply-To: <174722.rc883245279@nixpkgs.nixlore.dev>
References: <174722@nixpkgs.nixlore.dev> <174722.rc883245279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174722#discussion_r883725511
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1619,6 +1619,7 @@ let
>        homepage = "https://github.com/mongodb-labs/mongo-perl-bson-xs";
>        description = "XS implementation of MongoDB's BSON serialization (EOL)";
>        license = lib.licenses.asl20;
> +      platforms = lib.platforms.linux; # configure phase fails with "ld: unknown option: -mmacosx-version-min=10.12"

Tried it, didn't work
