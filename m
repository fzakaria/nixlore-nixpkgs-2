From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 11 Aug 2021 14:50:18 +0000
Message-ID: <112262.rc686907363@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r686907363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  pytestFlagsArray = [ "test/" ];
> +
> +  pythonImportsCheck = [ "ufl" ];
> +
> +  meta = with lib; {
> +    description = "A domain-specific language for finite element variational forms";
> +    homepage = "https://fenicsproject.org/";

Missing maintainer.
