From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 18 Sep 2022 11:35:08 +0000
Message-ID: <189091.rc973706031@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc969657735@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc969657735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r973706031
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +        "${pango.dev}/share/gir-1.0"
> +      ];
> +    in
> +    [
> +      (substituteAll {
> +        src = ./xdg_data_dirs.patch;
> +        xdg_data_dirs = "${dataDirPaths}";
> +      })

Fixed. Thanks for the tip!
