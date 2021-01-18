From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GnomeExtensions.Switcher: init at master
Date: Mon, 18 Jan 2021 13:24:00 +0000
Message-ID: <98038.rc559563946@nixpkgs.nixlore.dev>
In-Reply-To: <98038.patch.b23f6e3ecc73@nixpkgs.nixlore.dev>
References: <98038@nixpkgs.nixlore.dev> <98038.patch.b23f6e3ecc73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98038#discussion_r559563946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-switcher";
> +  version = "master";
> +
> +  src = fetchFromGitHub {
> +    owner = "daniellandau";
> +    repo = "switcher";
> +    rev = "${version}";

Please track a commit.
