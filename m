From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:24 +0000
Message-ID: <243062.rc1261628310@nixpkgs.nixlore.dev>
In-Reply-To: <243062.rc1261378576@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.rc1261378576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628310
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -85,11 +85,22 @@ let
> [...]
> +  };
> +
>  in pkgs.stdenv.mkDerivation {
>    name = "nixpkgs-manual";
>  
>    nativeBuildInputs = with pkgs; [
>      nixos-render-docs
> +    web-devmode

yeah, hard no. this is ***not*** going into the build deps for the manual itself. a devshell is fine, as done for nixos.
