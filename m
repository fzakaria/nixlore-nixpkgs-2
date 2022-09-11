From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 11:43:56 +0000
Message-ID: <189091.rc967812612@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc967780091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc967780091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967812612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +    hash = "sha256-VFJcPemwlucwUOCW4CNit6EB2CAmX1kYQeziAYP03os=";
> +  };
> +
> +  yarnNix = stdenv.mkDerivation {
> +    pname = "gnome-shell-extension-pano-yarn-nix";
> +    name = "gnome-shell-extension-pano-yarn-nix-${version}";
> +    version = "${version}";
> +    src = panoSource;

That is unfortunately not possible in Nixpkgs yet. There was a [RFC for allowing import-from-derivation in Nixpkgs](https://github.com/NixOS/rfcs/pull/109) but that part got scraped, If I am reading that correctly.
