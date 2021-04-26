From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Mon, 26 Apr 2021 02:00:31 +0000
Message-ID: <110454.rc619926968@nixpkgs.nixlore.dev>
In-Reply-To: <110454.rc619913280@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.rc619913280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r619926968
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, libX11
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "bucklespring";
> +  version = "git-2021-01-21";

see https://github.com/NixOS/nixpkgs/pull/110454#discussion_r615311545
