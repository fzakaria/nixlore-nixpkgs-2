From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] newlib: improve the nano version
Date: Tue, 21 Mar 2023 22:18:43 +0000
Message-ID: <222401.rc1144045136@nixpkgs.nixlore.dev>
In-Reply-To: <222401.patch.eca3d38d188d@nixpkgs.nixlore.dev>
References: <222401@nixpkgs.nixlore.dev> <222401.patch.eca3d38d188d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222401#discussion_r1144045136
X-GitHub-Login: SuperSandro2000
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

Where is meta?
