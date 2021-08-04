From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-file-browser: 1.1.1 -> 1.2.0
Date: Wed, 04 Aug 2021 14:43:40 +0000
Message-ID: <132631.rc682684741@nixpkgs.nixlore.dev>
In-Reply-To: <132631.rc682622737@nixpkgs.nixlore.dev>
References: <132631@nixpkgs.nixlore.dev> <132631.rc682622737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132631#discussion_r682684741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-file-browser/default.nix b/pkgs/applications/misc/rofi-file-browser/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "marvinkreis";
>      repo = pname;
> -    rev = version;
> -    sha256 = "10wk5sif3bmvsgyk2gdy0qhpv1b37zgzf89n3h0yh7pg195fi2gn";
> +    rev = "35d4a2b7bd0fa4a42f5d5a791c4bf0a0da65a974";

Please revert the change. We want to keep using the tag. In the future you can use nix-update to make this easier.
