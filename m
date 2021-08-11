From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 11 Aug 2021 14:50:07 +0000
Message-ID: <112262.rc686907187@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.b4146e0bc4f3@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.b4146e0bc4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r686907187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  pytestFlagsArray = [ "test/" ];
> +
> +  pythonImportsCheck = [ "ffc" ];
> +
> +  meta = with lib; {
> +    description = "A compiler for finite element variational forms";
> +    homepage = "https://fenicsproject.org/";

Missing maintainer.
