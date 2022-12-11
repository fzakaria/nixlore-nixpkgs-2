From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Sun, 11 Dec 2022 17:45:56 +0000
Message-ID: <196133.rc1045271830@nixpkgs.nixlore.dev>
In-Reply-To: <196133.rc1013277752@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.rc1013277752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1045271830
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -31,19 +42,33 @@ in
> [...]
>    v2 = flutterDrv {
>      pname = "flutter";
>      version = "2.10.5";
>      dartVersion = "2.16.2";
> -    hash = "sha256-DTZwxlMUYk8NS1SaWUJolXjD+JnRW73Ps5CdRHDGnt0=";
> +    flutterHash = {
> +      linux = "sha256-DTZwxlMUYk8NS1SaWUJolXjD+JnRW73Ps5CdRHDGnt0=";
> +    };

We should individually list all arches here them. Having two different formats is really confusing.
