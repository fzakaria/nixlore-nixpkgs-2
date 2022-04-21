From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 2.49.3 -> 2.50.0
Date: Thu, 21 Apr 2022 14:16:46 +0000
Message-ID: <168502.rc855236471@nixpkgs.nixlore.dev>
In-Reply-To: <168502.patch.8f25cec30f97@nixpkgs.nixlore.dev>
References: <168502@nixpkgs.nixlore.dev> <168502.patch.8f25cec30f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168502#discussion_r855236471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
> @@ -28,26 +28,16 @@ let
> [...]
> +    sha256 = "1psfgr8y4hh9yyzl04f7xbqb2y9k1xbja051j6b06q9dx7bmkmky";
>    };
>  
> -  patches = [
> -    # Fix cross.
> -    # https://gitlab.com/graphviz/graphviz/-/merge_requests/2281
> -    # Remove when version > 2.49.3.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
