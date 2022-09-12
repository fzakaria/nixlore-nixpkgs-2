From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Mon, 12 Sep 2022 10:20:32 +0000
Message-ID: <189091.rc968239867@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc968207288@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc968207288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r968239867
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +, gtk3
> +, libgda
> +, mkYarnModules
> +, nodePackages
> +, pango
> +, substituteAll
> +, yarn
> +, yarn2nix

Good catch, will fix it.
