From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sun, 06 Dec 2020 01:20:46 +0000
Message-ID: <105970.rc536928110@nixpkgs.nixlore.dev>
In-Reply-To: <105970.rc536831019@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.rc536831019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536928110
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "b2036fc4e5935bf459b1779b89b59a73be92da9f";
> +
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = "wayfire-plugins-extra";
> +    rev = version;
> +    sha256 = "sha256-u1gOd6Sp2hDgOA+gln6C+ADyzrI0HrGQFu5L0zFpZuE=";
> +    fetchSubmodules = true;

This a plugin for dbus interface it is not dbus. I will create a seperate package for it.
