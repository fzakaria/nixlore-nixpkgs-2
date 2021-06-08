From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Tue, 08 Jun 2021 02:49:49 +0000
Message-ID: <125934.rc647071431@nixpkgs.nixlore.dev>
In-Reply-To: <125934@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#discussion_r647071431
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -23,7 +24,7 @@ let
>  
>    pkg = self: stdenv.mkDerivation (attrs // {
>      name = "${name}-${version}";
> -    inherit version src buildInputs;
> +    inherit version src;

just putting it here so we don't forget.
Those changes were merged in a separate PR so you'll probably need to rebase
