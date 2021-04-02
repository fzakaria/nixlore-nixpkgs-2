From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.topicons-plus: 22 -> 27
Date: Fri, 02 Apr 2021 15:08:46 +0000
Message-ID: <118306.rc606279166@nixpkgs.nixlore.dev>
In-Reply-To: <118306.rc606274615@nixpkgs.nixlore.dev>
References: <118306@nixpkgs.nixlore.dev> <118306.rc606274615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118306#discussion_r606279166
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix b/pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "27";
>  
>    src = fetchFromGitHub {
>      owner = "phocean";
>      repo = "TopIcons-plus";
> -    rev = "v${version}";
> -    sha256 = "196s1gdir52gbc444pzrb5l7gn5xr5vqk5ajqaiqryqlmp3i8vil";
> +    rev = "${version}";

Squashed
