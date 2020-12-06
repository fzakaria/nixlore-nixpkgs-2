From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sun, 06 Dec 2020 22:07:47 +0000
Message-ID: <105970.rc537134410@nixpkgs.nixlore.dev>
In-Reply-To: <105970.rc536830603@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.rc536830603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r537134410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "8aa8260972edaba6d237e1a61217a4d2303edc3e";
> +
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = "wayfire";
> +    rev = version;
> +    sha256 = "sha256-r9k8e0LCDxr8tEZvcBbkvZ2RqcKXYX+/fxalKoqT15U=";
> +    fetchSubmodules = true;

Normally we try not to vendor packages that are already included in nixpkgs to reduce closure size.
