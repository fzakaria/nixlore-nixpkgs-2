From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckan 1.16.1 -> 1.29.2
Date: Fri, 14 Aug 2020 07:06:03 +0000
Message-ID: <95372.rc470447819@nixpkgs.nixlore.dev>
In-Reply-To: <95372.patch.289da2ab2318@nixpkgs.nixlore.dev>
References: <95372@nixpkgs.nixlore.dev> <95372.patch.289da2ab2318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95372#discussion_r470447819
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ckan/default.nix b/pkgs/games/ckan/default.nix
> @@ -1,44 +1,34 @@
> [...]
> +  version = "1.28.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "KSP-CKAN";
> -    repo = "CKAN";
> -    rev = "v${version}";
> -    sha256 = "0lfvl8w09lakz35szp5grfvhq8xx486f5igvj1m6azsql4n929lg";
> +  src = fetchurl {

This switches from building from source to downloading a precompiled binary. Building from source is highly prefered in nixpkgs. Did you bump into issues building from source?
