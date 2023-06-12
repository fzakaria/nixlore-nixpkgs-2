From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 12 Jun 2023 11:05:09 +0000
Message-ID: <217229.rc1226482679@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1226482679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/buildZigmodPackage.nix b/pkgs/development/tools/zigmod/buildZigmodPackage.nix
> @@ -0,0 +1,78 @@
> [...]
> +} @ attrs:
> +let
> +  depsDir = ".zigmod";
> +
> +  deps = stdenv.mkDerivation {
> +    inherit src;
> +
> +    name = "${name}-deps";

This would force us to refetch drops on every update. Is that necessary?
