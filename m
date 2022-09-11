From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 14:21:42 +0000
Message-ID: <189091.rc967836888@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc967780091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc967780091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967836888
X-GitHub-Login: michojel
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

I see. Thank you for your help. I reverted back to using pre-generated yarn.nix.
