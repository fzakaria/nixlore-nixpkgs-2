From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] newlib: improve the nano version
Date: Wed, 22 Mar 2023 20:34:43 +0000
Message-ID: <222401.rc1145380605@nixpkgs.nixlore.dev>
In-Reply-To: <222401.rc1144045136@nixpkgs.nixlore.dev>
References: <222401@nixpkgs.nixlore.dev> <222401.rc1144045136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222401#discussion_r1145380605
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
> @@ -45,8 +54,22 @@ stdenv.mkDerivation rec {
> [...]
> +    )
> +  '';
> +
>    passthru = {
>      incdir = "/${stdenv.targetPlatform.config}/include";
>      libdir = "/${stdenv.targetPlatform.config}/lib";
>    };
> -}

added meta
