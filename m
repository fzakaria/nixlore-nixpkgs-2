From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 15 Sep 2021 06:49:38 +0000
Message-ID: <128749.rc708888206@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc708786754@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc708786754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r708888206
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> +{ lib, stdenvNoCC, makeWrapper, nodejs }:
> +
> +{ src
> +, hash ? ""
> +, sha256 ? ""
> +, name ? null
> +, production ? true

ok, then it's a matter of changing what the production flag does. At the moment it only installs dependencies and not devDependencies.
