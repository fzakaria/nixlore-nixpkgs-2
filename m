From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Fri, 22 Jan 2021 10:51:12 +0000
Message-ID: <110454.rc562549533@nixpkgs.nixlore.dev>
In-Reply-To: <110454.rc562530112@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.rc562530112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r562549533
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, libX11
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "bucklespring";
> +  version = "2021-01-21";

i think the date adequately implies it's not a tagged release
i also think `unstable` when used, should be part of pname, as in `kicad-unstable`
