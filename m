From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice: init at 2.003
Date: Wed, 02 Nov 2022 16:17:55 +0000
Message-ID: <198964.rc1012011108@nixpkgs.nixlore.dev>
In-Reply-To: <198964.rc1012006739@nixpkgs.nixlore.dev>
References: <198964@nixpkgs.nixlore.dev> <198964.rc1012006739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198964#discussion_r1012011108
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/alice/default.nix b/pkgs/data/fonts/alice/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation (attrs: {
> +  pname = "Alice";
> +  version = "2.003";
> +
> +  outputs = [ "out" "woff2" ];

See the discussion in https://github.com/NixOS/nixpkgs/issues/182465#issuecomment-1207234828: most desktop users don't need the webfonts.
