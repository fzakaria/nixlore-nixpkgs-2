From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugin: 2019.0.0 -> 2021.0.0
Date: Mon, 07 Mar 2022 11:09:43 +0000
Message-ID: <162941.rc820603180@nixpkgs.nixlore.dev>
In-Reply-To: <162941.patch.f9a35e055bb9@nixpkgs.nixlore.dev>
References: <162941@nixpkgs.nixlore.dev> <162941.patch.f9a35e055bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162941#discussion_r820603180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
> @@ -37,21 +37,13 @@
> [...]
>      url = "mirror://sourceforge/hugin/hugin-${version}.tar.bz2";
> -    sha256 = "1l925qslp98gg7yzmgps10h6dq0nb60wbfk345anlxsv0g2ifizr";
> +    sha256 = "sha256-BHrqin+keESzTvJ8GdO2l+hJOdyx/bvrLCBGIbZu6tk=";
>    };
>  
> -  patches = [
> -    # Fixes build with exiv2 0.27.1
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
