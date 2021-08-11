From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 11 Aug 2021 14:49:49 +0000
Message-ID: <112262.rc686906937@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r686906937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dijitso/default.nix b/pkgs/development/python-modules/dijitso/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pytestFlagsArray = [ "test/" ];
> +
> +  pythonImportsCheck = [ "dijitso" ];
> +
> +  meta = with lib; {
> +    description = "Distributed just-in-time shared library building";
> +    homepage = "https://fenicsproject.org/";

Missing maintainer.
