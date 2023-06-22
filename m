From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: init at 0-unstable-2023-05-22
Date: Thu, 22 Jun 2023 14:51:43 +0000
Message-ID: <238453.rc1238647787@nixpkgs.nixlore.dev>
In-Reply-To: <238453.rc1238601778@nixpkgs.nixlore.dev>
References: <238453@nixpkgs.nixlore.dev> <238453.rc1238601778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238453#discussion_r1238647787
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, wrapQtAppsHook
> +, SDL2
> +, sqlite
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pegasus-frontend";
> +  version = "0-unstable-2023-05-22";

Just searched nixpkgs, this could be the first `0-unstable` version of a package. The `pegasus-frontend` repository uses `alpha16` or weekly releases to denote version. I'm fine whichever.
