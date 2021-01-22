From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dynamic-panel-transparency: init at 35
Date: Fri, 22 Jan 2021 21:53:11 +0000
Message-ID: <109875.rc562935072@nixpkgs.nixlore.dev>
In-Reply-To: <109875.rc562618812@nixpkgs.nixlore.dev>
References: <109875@nixpkgs.nixlore.dev> <109875.rc562618812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109875#discussion_r562935072
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/dynamic-panel-transparency/default.nix b/pkgs/desktops/gnome-3/extensions/dynamic-panel-transparency/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-dynamic-panel-transparency";
> +  version = "35";
> +
> +  src = fetchFromGitHub {
> +    owner = "ewlsh";
> +    repo = "dynamic-panel-transparency";
> +    rev = "0800c0a921bb25f51f6a5ca2e6981b1669a69aec";

The [commit](https://github.com/ewlsh/dynamic-panel-transparency/commits/master/dynamic-panel-transparency%40rockon999.github.io/metadata.json) i've picked is the last one that touched the `metadata.json`

Thank you for opening the PR.
