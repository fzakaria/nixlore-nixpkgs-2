From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oven-media-engine: 0.10.8 -> 0.10.9-hotfix
Date: Thu, 07 Jan 2021 11:03:54 +0000
Message-ID: <108653.rc553259744@nixpkgs.nixlore.dev>
In-Reply-To: <108653.patch.c5f894866541@nixpkgs.nixlore.dev>
References: <108653@nixpkgs.nixlore.dev> <108653.patch.c5f894866541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108653#discussion_r553259744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/oven-media-engine/default.nix b/pkgs/servers/misc/oven-media-engine/default.nix
> @@ -27,21 +29,29 @@ let
> [...]
>      rev = "v${version}";
> -    sha256 = "ec4yvS+4/rTBHGEx2OP0yoNGDtzPucFOcZJ0o0cCAHg=";
> +    sha256 = "1fhria0vwqsgmsglv5gn858li33vfy2dwy1f1qdd2jwikskb53am";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/AirenSoft/OvenMediaEngine/commit/ad83e1d2226445d649e4b7e0c75106e31af4940d.patch";

Can you add a comment why we need this?
