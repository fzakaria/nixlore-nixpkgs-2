From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butane: 0.10.0 -> 0.11.0
Date: Tue, 13 Apr 2021 12:27:14 +0000
Message-ID: <119327.rc612398743@nixpkgs.nixlore.dev>
In-Reply-To: <119327.rc612395855@nixpkgs.nixlore.dev>
References: <119327@nixpkgs.nixlore.dev> <119327.rc612395855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119327#discussion_r612398743
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1240,7 +1240,7 @@ in
>  
>    fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
>  
> -  fedora-coreos-config-transpiler = callPackage ../development/tools/fedora-coreos-config-transpiler { };
> +  fedora-coreos-config-transpiler = throw "fedora-coreos-config-transpiler has been renamed to 'butane'.";

Ah, so that is where it goes, thanks for pointing that out! Moved.
