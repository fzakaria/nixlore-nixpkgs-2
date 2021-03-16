From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 22:07:24 +0000
Message-ID: <116544.rc595573916@nixpkgs.nixlore.dev>
In-Reply-To: <116544.rc595536664@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.rc595536664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595573916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -2,23 +2,24 @@
> [...]
> -    sha256 = "1xsa3h8zhf29p0mi90baxpr76jkd9pd1gr97ky8cnjbcs4isj9j0";
> +    sha256 = "0y3ycrvz72z8frvan12hv831v89vn8hx5v21q7w1y94izn8b08kk";
>    };
>  
>    patches = [
>      ./sway-config-no-nix-store-references.patch
>      ./load-configuration-from-etc.patch
> +    ./sway-allow-wlroots-13.patch

Such version ranges changes should use substituteInPlace.
