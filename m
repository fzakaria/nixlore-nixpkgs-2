From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: use latest version by default
Date: Tue, 11 Oct 2022 17:39:41 +0000
Message-ID: <195052.rc992614442@nixpkgs.nixlore.dev>
In-Reply-To: <195052.rc990846253@nixpkgs.nixlore.dev>
References: <195052@nixpkgs.nixlore.dev> <195052.rc990846253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195052#discussion_r992614442
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19690,7 +19690,7 @@ with pkgs;
>  
>    libdwarf = callPackage ../development/libraries/libdwarf { };
>    dwarfdump = libdwarf.bin;
> -  libdwarf_0_4 = callPackage ../development/libraries/libdwarf/0.4.nix { };
> +  libdwarf_20210528 = callPackage ../development/libraries/libdwarf/20210528.nix { };

Shall we keep the package until libdwarf 2.0 released?

[HHVM](https://github.com/facebook/hhvm) is using 20210528, because libdwarf 0.x has an include path different from 201xxxxx versions and the include path is expected to change back in 2.0



See https://github.com/davea42/libdwarf-code/issues/51
