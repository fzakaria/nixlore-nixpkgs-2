From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.13.13 -> 0.13.15
Date: Mon, 08 Nov 2021 16:24:57 +0000
Message-ID: <145080.rc744889134@nixpkgs.nixlore.dev>
In-Reply-To: <145080.patch.f3784bc57c4a@nixpkgs.nixlore.dev>
References: <145080@nixpkgs.nixlore.dev> <145080.patch.f3784bc57c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145080#discussion_r744889134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -9,15 +9,15 @@ in
>  buildGoModule rec {
>    pname = "faas-cli";
>    # When updating version change rev.
> -  version = "0.13.13";
> -  rev = "72816d486cf76c3089b915dfb0b66b85cf096634";
> +  version = "0.13.15";
> +  rev = "b562392b12a78a11bcff9c6fca5a47146ea2ba0a";
>    platform = faasPlatform stdenv.targetPlatform;

Doesn't this belong into meta?
