From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Mon, 02 Jan 2023 22:37:34 +0000
Message-ID: <205364.rc1060203323@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1051189958@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1051189958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1060203323
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -4,64 +4,81 @@
> [...]
>    src = fetchFromGitHub {
>      repo = "gtk";
>      owner = "catppuccin";
> -    rev = "v-${version}";
> -    sha256 = "sha256-oTAfURHMWqlKHk4CNz5cn6vO/7GmQJM2rXXGDz2e+0w=";
> +    rev = "v${version}";
> +    sha256 = "sha256-OFJeuwRBjqIGdP1vPX431DtpkPYZPgvUw3KFBrIsWnE=";
> +    fetchSubmodules = true;

It seems like it works if I `chmod -R +w` the entire colloid source. Is this good enough?
