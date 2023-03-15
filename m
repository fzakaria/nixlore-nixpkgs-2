From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: mark as broken
Date: Wed, 15 Mar 2023 21:55:38 +0000
Message-ID: <221320.rc1137814319@nixpkgs.nixlore.dev>
In-Reply-To: <221320.rc1137812643@nixpkgs.nixlore.dev>
References: <221320@nixpkgs.nixlore.dev> <221320.rc1137812643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221320#discussion_r1137814319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
> @@ -30,6 +30,13 @@ rustPlatform.buildRustPackage rec {
>      nix
>    ];
>  
> +  # not compatible with current nix version:
> +  # $ harmonia
> +  # The program must call nix::initNix() before calling any libstore library functions.
> +  # [1]    148943 IOT instruction (core dumped)  ./result/bin/harmonia
> +  # See https://github.com/nix-community/harmonia/ for a maintained fork

Why not use your fork?
