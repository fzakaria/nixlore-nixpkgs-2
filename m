From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 07:21:45 +0000
Message-ID: <189091.rc967774422@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc959412150@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc959412150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967774422
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-pano";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "oae";
> +    repo = "gnome-shell-pano";
> +    rev = version;

fixed
