From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 29 Mar 2023 18:28:45 +0000
Message-ID: <222254.rc1152336337@nixpkgs.nixlore.dev>
In-Reply-To: <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1152336337
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +with python3.pkgs;

As I mentioned in your other PR, please use arguments to get python packages/functions rather than a blanket `with` (which is discouraged in packages)
