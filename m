From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dynamic-panel-transparency: init at 35
Date: Fri, 22 Jan 2021 13:08:21 +0000
Message-ID: <109875.rc562618812@nixpkgs.nixlore.dev>
In-Reply-To: <109875.patch.83db53885769@nixpkgs.nixlore.dev>
References: <109875@nixpkgs.nixlore.dev> <109875.patch.83db53885769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109875#discussion_r562618812
X-GitHub-Login: jtojnar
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

https://github.com/ewlsh/dynamic-panel-transparency/issues/135
