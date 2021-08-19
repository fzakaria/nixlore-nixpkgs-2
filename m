From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules: add auth-a2aclr
Date: Thu, 19 Aug 2021 18:47:31 +0000
Message-ID: <134332.rc692395260@nixpkgs.nixlore.dev>
In-Reply-To: <134332.patch.f5bbf7c66ca6@nixpkgs.nixlore.dev>
References: <134332@nixpkgs.nixlore.dev> <134332.patch.f5bbf7c66ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134332#discussion_r692395260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -33,6 +33,38 @@ in
> [...]
> +    inputs =
> +      let
> +        inherit ((import (fetchFromGitHub {
> +          owner = "ngi-nix";
> +          repo = "arpa2";
> +          rev = "c31b76bfc0139f59236224dc51bc28f262e77665";
> +          sha256 = "sha256-eU7mRu+xoEwdW+zPkVWkxIfnziQX8QiXScor7d1oHD8=";
> +        })).packages.x86_64-linux) arpa2common;

We don't want to do that in nixpkgs. Please upstream the changes.
