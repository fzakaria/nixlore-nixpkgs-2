From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpano: init 0.16.1
Date: Thu, 13 Jul 2023 20:49:54 +0000
Message-ID: <243301.rc1263042261@nixpkgs.nixlore.dev>
In-Reply-To: <243301.patch.7843bd9b1c6c@nixpkgs.nixlore.dev>
References: <243301@nixpkgs.nixlore.dev> <243301.patch.7843bd9b1c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243301#discussion_r1263042261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xpano/default.nix b/pkgs/applications/graphics/xpano/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildInputs = [
> +    opencv
> +    SDL2
> +    gtk3
> +    spdlog
> +  ] ++
> +  lib.optionals (lib.versionAtLeast exiv2.version "0.28.0") [ exiv2 ];

We should rather add a todo
